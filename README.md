# skill_vimstyle

A [Claude Code](https://docs.anthropic.com/en/docs/claude-code) skill that teaches Claude how to build keyboard-first, vim-style UI pages with:

- **j/k navigation** through lists
- **Fuzzy search** with `/` to focus
- **Keyboard hints** (kbd badges) for all actions
- **Six-layer keyboard handler** (dialogs > overlays > search > edit > list nav)
- **Focus overlays**, confirmation dialogs, save/discard prompts
- **Mouse interaction** that stays out of the way

Built for React + Tailwind CSS (dark theme, zinc/violet palette).

## One-line install

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/cellexec/skill_vimstyle/main/install.sh)
```

This clones the latest version and copies the skill into `~/.claude/skills/vimstyle-ui/`.

## Manual install

```bash
git clone https://github.com/cellexec/skill_vimstyle.git
mkdir -p ~/.claude/skills/vimstyle-ui
cp skill_vimstyle/.claude/skills/vimstyle-ui/SKILL.md ~/.claude/skills/vimstyle-ui/SKILL.md
```

## Update

Run the same one-liner again -- it overwrites with the latest version.

## Usage

Once installed, the skill is automatically available in every Claude Code session. Trigger it by:

- Using the slash command: `/vimstyle-ui`
- Asking Claude to "build a vim-style page"
- Saying "add vim navigation" or "make it keyboard-first"

## How it works

Claude Code loads skills from `~/.claude/skills/` (global) and `.claude/skills/` (per-project). This repo provides a global skill that gives Claude detailed patterns for building keyboard-navigable UI pages.

The skill file (`.claude/skills/vimstyle-ui/SKILL.md`) contains:

- Layout template (header, content, bottom hints)
- List item states (selected, editing, default)
- Fuzzy search implementation (match, indices, highlight component)
- Complete keyboard handler with six priority layers
- Scroll-into-view, mouse interaction patterns
- Overlay, dialog, and save/discard patterns
- Required state and spacing rules

## Per-project install

If you only want the skill in a specific project instead of globally:

```bash
# From your project root
mkdir -p .claude/skills/vimstyle-ui
curl -fsSL https://raw.githubusercontent.com/cellexec/skill_vimstyle/main/.claude/skills/vimstyle-ui/SKILL.md \
  -o .claude/skills/vimstyle-ui/SKILL.md
```

Then commit the `.claude/skills/` directory to your repo so collaborators get it too.

## License

MIT
