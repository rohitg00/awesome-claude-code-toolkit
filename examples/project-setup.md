# Example: Setting Up a New Project with the Toolkit

This walkthrough sets up a new Next.js project with Claude Code Toolkit.
Follow the [manual clone instructions](../README.md#quick-install) first.
If you already have a checkout, set `toolkit` below to its location.

## 1. Initialize the Project

```bash
toolkit="$HOME/.claude/plugins/claude-code-toolkit"
pnpm create next-app@latest my-saas-app --typescript --tailwind --app --src-dir
cd my-saas-app
git init && git add -A && git commit -m "Initial Next.js scaffold"
```

## 2. Create CLAUDE.md

Start with the full-stack template. If your scaffold already includes a
`CLAUDE.md`, compare it with the template and merge the parts you need.

```bash
cp -n "$toolkit/templates/claude-md/fullstack-app.md" ./CLAUDE.md
```

Edit `CLAUDE.md` to reflect your actual stack, commands, and project structure.

## 3. Add Rules

Copy the rules you want to use into `.claude/rules/`.

```bash
mkdir -p .claude/rules
cp -n "$toolkit"/rules/{coding-style,testing,security,api-design,git-workflow}.md .claude/rules/
```

## 4. Configure MCP Servers (Optional)

Review the [full-stack example](../mcp-configs/fullstack.json). Add only the
servers you need to `.mcp.json` at the project root. Follow the
[Claude Code MCP guide](https://code.claude.com/docs/en/mcp) to configure
paths and reference credentials through environment variables.

## 5. Set Up Hooks (Optional)

Review the [hook scripts](../hooks/scripts/) before copying them.

```bash
cp -Rn "$toolkit/hooks" .claude/
```

Copying scripts does not enable them. Follow the [hooks guide](https://code.claude.com/docs/en/hooks-guide)
to register selected commands in `.claude/settings.json`. Check that each
command points to the right script under `.claude/hooks/scripts/` and test it
with sample input before enabling it.

## 6. Add Contexts

Copy the context files you plan to use.

```bash
mkdir -p .claude/contexts
cp -n "$toolkit"/contexts/{dev,review,debug,deploy}.md .claude/contexts/
```

Ask Claude to read the relevant file when you switch tasks.

## 7. Install Skills (Optional)

From the project root, copy the bundled skills you want into `.claude/skills/`.
The loop skips existing skills and symlinks so your local edits stay intact.

```bash
mkdir -p .claude/skills
for skill in tdd-mastery api-design-patterns security-hardening; do
  dest=".claude/skills/$skill"
  if [[ ! -e "$dest" && ! -L "$dest" ]]; then
    cp -R "$toolkit/skills/$skill" "$dest"
  fi
done
```

## 8. Verify the Setup

Confirm which skill files are present if you completed step 7.

```bash
ls .claude/skills/*/SKILL.md
```

Start Claude Code from the project root. Check that `/tdd-mastery` appears
in the command menu if you installed it. Review any hooks and MCP servers
you enabled before granting them access.

## 9. First Development Session

Try a small task that uses a context file and the project's testing rules.

```
> Read .claude/contexts/dev.md and .claude/rules/testing.md.
> Write a failing test for an empty email address on the signup form.
> Show me the failure before implementing the validation.
```

## Project Structure After Setup

```
my-saas-app/
  .claude/
    rules/          - Coding standards and conventions
    hooks/          - Optional hook scripts
    settings.json   - Optional hook registrations
    contexts/       - Working mode definitions
    skills/         - Optional project skills
  .mcp.json         - Optional MCP server configuration
  src/              - Application source code
  CLAUDE.md         - Project context for Claude Code
  package.json
```
