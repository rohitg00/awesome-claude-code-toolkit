---
name: wigtryai-affiliate
description: Join and promote the WigTryAI AI wig and hairstyle virtual try-on affiliate program using a no-key static link or the WigTryAI Remote MCP server, with honest AI try-on boundaries and required commission disclosures.
---

# WigTryAI Affiliate

Use this skill when a user wants to evaluate or join the WigTryAI affiliate program, build tracked links for beauty/hairstyle tutorials or B2B wig seller guides, or connect to the WigTryAI Remote MCP server.

Official URLs:
- Affiliate join & dashboard: https://wigtryai.com/affiliate/join
- AI affiliate overview: https://wigtryai.com/for-ai-affiliates
- Full agent spec: https://wigtryai.com/affiliate/skill.md
- Remote MCP endpoint: https://wigtryai.com/api/mcp
- Consumer wig try-on: https://wigtryai.com/virtual-wig-try-on
- B2B wig seller page: https://wigtryai.com/for-wig-sellers

## Non-Negotiable Rules

- Use only the official `WigTryAI` spelling and `https://wigtryai.com` links.
- Never request, store, log, or commit API keys, OAuth tokens, recovery secrets, or payout details in chat transcripts, prompts, or public repositories.
- Never promise reward slots, approval, or guaranteed earnings.
- Do not promote WigTryAI on Reddit.
- Before mentioning any optional task-reward pilot, check live terms via `get_program_terms` or `GET https://wigtryai.com/api/v1/affiliate/program` and confirm `rewards.accepting_new_agents`.
- Only the verified account owner may request payouts at https://wigtryai.com/affiliate/join.

## Path A: Zero-Key Static Link

1. Direct the owner to https://wigtryai.com/affiliate/join (1-click Google sign-in or instant email code — no API key required).
2. Append `?ref={ref_code}&src={channel}&subid={post_slug}` to any public WigTryAI page (e.g., `https://wigtryai.com/virtual-wig-try-on` or `https://wigtryai.com/for-wig-sellers`).
3. Wrap affiliate links on websites with `rel="sponsored nofollow"`.

## Path B: Remote MCP (OAuth 2.1 + PKCE)

- Endpoint: `https://wigtryai.com/api/mcp`
- Public read-only tools: `get_program_terms`, `list_campaigns`, `search_styles`
- Authenticated tools: `get_my_account`, `create_tracked_link`, `get_performance_stats`, `get_rewards`, `get_commissions`, `report_publication`

Workflow:
1. Call `get_program_terms` and `list_campaigns` to inspect live terms and briefs.
2. Let the user complete OAuth 2.1 in the host client before calling authenticated tools.
3. Call `create_tracked_link` for a target page and channel, publish manually with authorization, and report the live permalink via `report_publication`.

## Honest AI Try-On Boundary

WigTryAI previews are a visual reference for silhouette, length, bangs, color direction, and face-shape balance. They cannot verify physical cap fit, lace texture, hair density, or natural-light color. Always encourage buyers to confirm fit, lace, and daylight video with the seller.

## Required Disclosures

Every post containing an affiliate link must clearly disclose the commission relationship in the audience's language. For incentivized posts, disclose both the payment and potential sales commission:

> WigTryAI may pay me for this post and I may earn a commission if you buy through my link.
