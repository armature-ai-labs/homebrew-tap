# Armature AI Labs Homebrew tap

```bash
brew install armature-ai-labs/tap/geas          # geas CLI and its workspace (macOS arm64, Linux x86-64)
brew install --cask armature-ai-labs/tap/geas   # Geas desktop app (macOS, Apple silicon)
```

After installing the CLI, create your workspace once (in ~/geas; geas finds it from any folder):

```bash
geas init
```

Geas: https://github.com/armature-ai-labs/geas (Apache-2.0). The app is signed with a Developer ID
and notarised by Apple. These files are updated for each release by `scripts/update-tap.sh` in the
Geas repo.
