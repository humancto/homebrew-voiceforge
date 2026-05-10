# homebrew-voiceforge

Homebrew tap for [voiceforge](https://github.com/humancto/voice-forge) —
a local voice runtime for the terminal.

## Install

```bash
brew tap humancto/voiceforge
brew install voiceforge
voiceforge --version
```

## What this tap ships

- **`voiceforge`** — the prebuilt CLI binary (macOS, both Apple Silicon
  and Intel). The voice-cloning runtime (~1.7 GB Python + GPT-SoVITS
  v2) is opt-in via `voiceforge install-cloning` after install.

That's it. One formula, one binary. Everything else lives in
[humancto/voice-forge](https://github.com/humancto/voice-forge).

## Why brew?

`brew install voiceforge` is the path for users who already manage
their CLI tools through Homebrew. The alternative is the universal
installer:

```bash
curl -fsSL https://raw.githubusercontent.com/humancto/voice-forge/main/install.sh | bash
```

Both produce the exact same binary. Brew adds upgrade tracking
(`brew upgrade voiceforge`), uninstall (`brew uninstall voiceforge`),
and the muscle memory mac dev users already have.

## Auto-bumped on every release

The formula here is rewritten by
[`.github/workflows/bump-tap.yml`](https://github.com/humancto/voice-forge/blob/main/.github/workflows/bump-tap.yml)
in the engine repo on every published release. Don't open PRs against
the formula manually — they'll be overwritten on the next bump.

## Codesigning note

The binary ships **unsigned** today (Apple Developer ID notarization
is on the roadmap as 5.2.1). On macOS Sonoma+ you may see "developer
cannot be verified" on first run. Clear with:

```bash
xattr -d com.apple.quarantine $(brew --prefix)/bin/voiceforge
```

The `install.sh` path auto-strips this xattr; brew does not. Notarized
builds are coming.

## Issues

File CLI / formula bugs at https://github.com/humancto/voice-forge/issues
— this repo only exists to host the formula.

## License

The formula itself is MIT (this repo). The voiceforge binary is also
MIT — see https://github.com/humancto/voice-forge/blob/main/LICENSE.
Pre-rendered voice packs use a separate educational-use license; see
https://github.com/humancto/voice-forge-packs.
