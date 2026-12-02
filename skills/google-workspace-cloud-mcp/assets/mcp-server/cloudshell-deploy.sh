#!/usr/bin/env bash
# Google Workspace Cloud MCP: first deploy, run in Google Cloud Shell.
#
# Cloud Shell is a browser tab in the Google Cloud console. Nothing runs on a
# personal computer. The script creates no key file and prints no secret.
#
# What it does, in order:
#   1. Enables the APIs and creates the keyless service account.
#   2. Creates the token signing key inside Secret Manager.
#   3. Deploys the server to Cloud Run and reads back its URL.
#   4. Stops and shows the two console steps only a super administrator can do.
#   5. Stores the Google sign-in client and finishes the configuration.
#
# Run it again at any time. Every step checks what exists first.
#
#   bash cloudshell-deploy.sh
set -euo pipefail

SERVICE="gws-cloud-mcp"
SA_NAME="gws-mcp"
JWT_SECRET="gws-mcp-jwt-key"
CLIENT_SECRET="gws-mcp-google-client-secret"
REGION="${REGION:-us-central1}"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

say()  { printf '\n\033[1;34m==>\033[0m %s\n' "$*"; }
note() { printf '    %s\n' "$*"; }
die()  { printf '\n\033[1;31mSTOPPED:\033[0m %s\n' "$*" >&2; exit 1; }
ask()  { local var="$1" prompt="$2" value=""; read -r -p "    ${prompt}: " value; printf -v "$var" '%s' "$value"; }

[[ -f "${HERE}/server.py" ]] || die "Run this from the mcp-server folder of the repository."
command -v gcloud >/dev/null || die "gcloud is not available. Open Google Cloud Shell and run this there."

PROJECT="$(gcloud config get-value project 2>/dev/null || true)"
[[ -n "${PROJECT}" && "${PROJECT}" != "(unset)" ]] || die "No project is selected. Run: gcloud config set project YOUR_PROJECT_ID"
PROJECT_NUMBER="$(gcloud projects describe "${PROJECT}" --format='value(projectNumber)')"
SA_EMAIL="${SA_NAME}@${PROJECT}.iam.gserviceaccount.com"

say "Project ${PROJECT}, region ${REGION}"
ask DOMAIN  "Company domain (for example example.com)"
ask ADMINS  "Administrator sign-in emails, comma separated"
ask SUBJECT "One super administrator email, used for Directory calls and system mail"
[[ "${DOMAIN}" == *.* && "${ADMINS}" == *@* && "${SUBJECT}" == *@* ]] || die "Domain or email format is not valid."

say "1 of 5  Enable APIs (about 1 minute)"
gcloud services enable --quiet \
  run.googleapis.com cloudbuild.googleapis.com artifactregistry.googleapis.com \
  secretmanager.googleapis.com iamcredentials.googleapis.com \
  admin.googleapis.com gmail.googleapis.com calendar-json.googleapis.com \
  drive.googleapis.com tasks.googleapis.com people.googleapis.com

say "2 of 5  Service account with no key"
if ! gcloud iam service-accounts describe "${SA_EMAIL}" >/dev/null 2>&1; then
  gcloud iam service-accounts create "${SA_NAME}" --display-name "Google Workspace Cloud MCP"
  sleep 8   # a new account takes a few seconds to be usable in IAM bindings
fi
# The service signs its own delegation tokens through the IAM signJwt API.
gcloud iam service-accounts add-iam-policy-binding "${SA_EMAIL}" --quiet \
  --member "serviceAccount:${SA_EMAIL}" --role roles/iam.serviceAccountTokenCreator >/dev/null
# Cloud Run builds from source with the default compute account on new projects.
gcloud projects add-iam-policy-binding "${PROJECT}" --quiet --condition=None \
  --member "serviceAccount:${PROJECT_NUMBER}-compute@developer.gserviceaccount.com" \
  --role roles/run.builder >/dev/null 2>&1 || note "Could not grant the build role. The deploy step reports it if that matters."
SA_UNIQUE_ID="$(gcloud iam service-accounts describe "${SA_EMAIL}" --format='value(uniqueId)')"

say "3 of 5  Token signing key in Secret Manager"
if ! gcloud secrets describe "${JWT_SECRET}" >/dev/null 2>&1; then
  # 64 random characters, piped straight into Secret Manager. Never displayed.
  head -c 48 /dev/urandom | base64 | tr -d '\n=+/' | head -c 64 \
    | gcloud secrets create "${JWT_SECRET}" --replication-policy automatic --data-file=- >/dev/null
  note "Created ${JWT_SECRET}."
else
  note "${JWT_SECRET} exists. Kept as it is."
fi
gcloud secrets add-iam-policy-binding "${JWT_SECRET}" --quiet \
  --member "serviceAccount:${SA_EMAIL}" --role roles/secretmanager.secretAccessor >/dev/null

deploy() {  # deploy "<env vars, @ separated>" "<secrets, comma separated>"
  gcloud run deploy "${SERVICE}" --quiet --region "${REGION}" --source "${HERE}" \
    --service-account "${SA_EMAIL}" --allow-unauthenticated \
    --port 8080 --memory 1Gi --cpu 1 --timeout 300 --min-instances 0 --max-instances 10 \
    --set-env-vars "^@^$1" --set-secrets "$2" --command python --args server.py
}
BASE_VARS="PRIMARY_DOMAIN=${DOMAIN}@ADMIN_EMAILS=${ADMINS}@ADMIN_EMAIL=${SUBJECT}"

say "4 of 5  Deploy to Cloud Run (about 4 minutes)"
deploy "${BASE_VARS}" "JWT_SIGNING_KEY=${JWT_SECRET}:latest" \
  || die "The deploy failed. Read the error above. An organisation policy that blocks public services is the usual cause: allow allUsers on this one service."
URL="$(gcloud run services describe "${SERVICE}" --region "${REGION}" --format='value(status.url)')"
note "Service URL: ${URL}"

SCOPES="https://www.googleapis.com/auth/gmail.readonly,https://www.googleapis.com/auth/gmail.modify,https://www.googleapis.com/auth/gmail.send,https://www.googleapis.com/auth/calendar.readonly,https://www.googleapis.com/auth/calendar,https://www.googleapis.com/auth/drive.readonly,https://www.googleapis.com/auth/drive,https://www.googleapis.com/auth/tasks.readonly,https://www.googleapis.com/auth/contacts.readonly,https://www.googleapis.com/auth/admin.directory.user.readonly,https://www.googleapis.com/auth/admin.directory.user,https://www.googleapis.com/auth/admin.directory.group.readonly,https://www.googleapis.com/auth/admin.directory.group,https://www.googleapis.com/auth/admin.directory.orgunit.readonly,https://www.googleapis.com/auth/admin.reports.audit.readonly,https://www.googleapis.com/auth/admin.reports.usage.readonly"

cat <<EOF

------------------------------------------------------------------------------
 Two steps in the browser. Only a super administrator can do them.
------------------------------------------------------------------------------

 A. Domain-wide delegation
    Open  https://admin.google.com/ac/owl/domainwidedelegation
    Add new.
      Client ID:  ${SA_UNIQUE_ID}
      Scopes (one line):
${SCOPES}

 B. Google sign-in client
    Open  https://console.cloud.google.com/apis/credentials?project=${PROJECT}
    First set the consent screen: User type Internal.
    Create credentials, OAuth client ID, Web application.
      Authorised redirect URI:  ${URL}/auth/callback
    Keep the page open. The next two prompts take its Client ID and secret.

------------------------------------------------------------------------------
EOF

say "5 of 5  Store the sign-in client and finish"
ask CLIENT_ID "Client ID from step B (ends in .apps.googleusercontent.com)"
[[ "${CLIENT_ID}" == *.apps.googleusercontent.com ]] || die "That is not a Google client ID. Run the script again when step B is done."
# -s: the secret is not shown while typed and is not written to shell history.
read -r -s -p "    Client secret from step B (hidden while typed): " CLIENT_SECRET_VALUE; echo
[[ -n "${CLIENT_SECRET_VALUE}" ]] || die "The client secret is empty."
if gcloud secrets describe "${CLIENT_SECRET}" >/dev/null 2>&1; then
  printf '%s' "${CLIENT_SECRET_VALUE}" | gcloud secrets versions add "${CLIENT_SECRET}" --data-file=- >/dev/null
else
  printf '%s' "${CLIENT_SECRET_VALUE}" | gcloud secrets create "${CLIENT_SECRET}" --replication-policy automatic --data-file=- >/dev/null
fi
unset CLIENT_SECRET_VALUE
gcloud secrets add-iam-policy-binding "${CLIENT_SECRET}" --quiet \
  --member "serviceAccount:${SA_EMAIL}" --role roles/secretmanager.secretAccessor >/dev/null

deploy "${BASE_VARS}@PUBLIC_URL=${URL}@GOOGLE_CLIENT_ID=${CLIENT_ID}" \
  "JWT_SIGNING_KEY=${JWT_SECRET}:latest,GOOGLE_CLIENT_SECRET=${CLIENT_SECRET}:latest" \
  || die "The final deploy failed. Read the error above."

say "Check"
READY="$(curl -fsS "${URL}/readyz" || true)"
note "${READY:-readyz did not answer}"
cat <<EOF

 Done.
   Connector URL for Claude:  ${URL}/mcp
   Sign in as an administrator, then call workspace_connection_check.
   A source that reports a scope error means step A is missing that scope.
   Delegation changes can take up to 15 minutes to apply.

EOF
