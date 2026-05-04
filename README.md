# dotfiles

Personal cross-machine config for xfaraday's setup (Arch Linux, KDE/Wayland, zsh, Claude Code).

## Layout

The repo mirrors the home directory: a file at `./<path>` symlinks to `~/<path>`. For example, `./.claude/settings.json` is symlinked from `~/.claude/settings.json`.

## What's tracked

- `.claude/settings.json` — Claude Code user settings: enabled plugins, marketplace sources, `effortLevel`, etc. Re-pulls plugins on a fresh machine.
- `.claude/agents/` — custom subagent definitions (one `.md` per agent). The directory itself is symlinked, so newly-created agents are tracked automatically.
- `.zshrc` — primary shell config (aliases, plugins, keybindings, prompt, nvm/PATH).
- `.bashrc` — minimal fallback shell config used when scripts run under bash.
- `.config/starship.toml` — starship prompt theme.

## What's NOT tracked (see `.gitignore`)

- `~/.claude.json` and any credential files — contains OAuth tokens / MCP secrets.
- `~/.claude/plugins/` and other caches — re-downloaded from marketplaces on demand.
- `~/.claude/projects/`, `sessions/`, `tasks/`, `agent-memory/` — local conversation history and per-project state.
- `.claude/settings.local.json` — machine-specific permission overrides.

## New machine setup

```bash
git clone git@github.com:xFaraday/dotfiles.git ~/coding/dotfiles
mkdir -p ~/.claude ~/.config
ln -s ~/coding/dotfiles/.claude/settings.json   ~/.claude/settings.json
ln -s ~/coding/dotfiles/.claude/agents          ~/.claude/agents
ln -s ~/coding/dotfiles/.zshrc                  ~/.zshrc
ln -s ~/coding/dotfiles/.bashrc                 ~/.bashrc
ln -s ~/coding/dotfiles/.config/starship.toml   ~/.config/starship.toml
```

Move any pre-existing files aside first if the destinations already exist (`mv ~/.zshrc ~/.zshrc.bak`). Start Claude Code; enabled plugins auto-install from their marketplaces.

## Editing

Edit files directly — they're symlinks, so changes land in the repo. Then `git add` / `git commit` / `git push` from `~/coding/dotfiles`.
