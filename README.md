# claude-kit

Skills and subagents for Claude Code, installed into `~/.claude`.

## Cloud sessions (claude.ai/code): environment Setup script

```bash
git clone --depth 1 https://github.com/z3t0x-oss/claude-kit /tmp/claude-kit && bash /tmp/claude-kit/install.sh
```

## Local computer

```bash
git clone https://github.com/z3t0x-oss/claude-kit ~/claude-kit && bash ~/claude-kit/install.sh
```
Update later: `cd ~/claude-kit && git pull && bash install.sh`

## Video skills (fetched at install time)

- remotion-dev/skills (14 Remotion skills). Remotion itself is free for individuals and companies of up to 3 people; larger teams need a company license (remotion.dev/license).
- Vincentwei1021/video-shotcraft (Apache 2.0): cinematic product videos with Remotion.

## Token savers (set up by install.sh)

- RTK (rtk-ai/rtk, Apache 2.0): installs the checksum-verified release binary to ~/.local/bin and runs `rtk init -g --agent claude --auto-patch`. Skipped if the download fails.
- Caveman (JuliusBrussee/caveman, Apache 2.0): skills `caveman` and `caveman-compress`; a line in ~/.claude/CLAUDE.md turns caveman mode on at session start. Say "normal mode" to turn it off; delete the `claude-kit:caveman` block to disable it for good.

## Contents

Skills: ui-ux-pro-max, impeccable, design-taste-frontend (taste-skill), web-design-guidelines, vercel-react-best-practices, vercel-composition-patterns, design-md-references.

Marketing (coreyhaines31/marketingskills, MIT): copywriting, cro, ad-creative, ads, social, product-marketing, offers, pricing, marketing-psychology, launch, emails, video, customer-research, marketing-ideas.

Agents (16): node-specialist, webhook-engineer, frontend-developer, postgres-pro, prompt-engineer, python-pro, code-reviewer, security-auditor, debugger, gdpr-ccpa-compliance, deployment-engineer, quant-analyst, risk-manager, landing-page-copywriter, seo-specialist, content-marketer.

Sources (each keeps its own license file): nextlevelbuilder/ui-ux-pro-max-skill (MIT), pbakaus/impeccable (Apache 2.0), Leonxlnx/taste-skill (MIT), vercel-labs/agent-skills (MIT), rohitg00/awesome-claude-design (MIT), coreyhaines31/marketingskills (MIT), VoltAgent/awesome-claude-code-subagents (MIT), wshobson/agents (MIT).
