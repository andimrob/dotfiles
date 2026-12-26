### Installation

If this is a fresh MacOS installation first we need Xcode:

```bash
# If this is a fresh MacOS installation first we need Xcode:
sudo xcode-select --install
chezmoi init
brew bundle
eval $(op signin)
chezmoi apply
```

### Tests

[mise](https://mise.jdx.dev) installs what the tests need. A cloud session also gets
chezmoi and Codex, from `mise.cloud.toml`; a machine that uses these dotfiles has its own.

```bash
mise trust
mise install
mise run test
```

### Codex permissions

[Claude-to-Codex permissions](codex-permissions.md) are generated from the shared
Claude settings template and applied at the user level with chezmoi.
