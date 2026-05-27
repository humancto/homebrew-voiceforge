# typed: false
# frozen_string_literal: true

# voiceforge — local voice runtime for the terminal.
# Cloned voices, pre-rendered packs, daemon + agent integrations.
# https://github.com/humancto/voice-forge
#
# This formula installs only the prebuilt CLI binary. The ~1.7 GB
# voice-cloning runtime (Python 3.11 + GPT-SoVITS v2) is opt-in via
# `voiceforge install-cloning` after install. Pre-rendered packs work
# without it.
#
# This file is auto-bumped on each engine release by
# .github/workflows/bump-tap.yml in humancto/voice-forge. To upgrade
# the formula manually, run that workflow's `Bump tap formula`
# action.
class Voiceforge < Formula
  desc "Local voice runtime — turn terminal events into spoken reactions in any voice"
  homepage "https://github.com/humancto/voice-forge"
  version "0.4.1"
  license "MIT"

  # macOS only for now. Linuxbrew users have install.sh.
  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/humancto/voice-forge/releases/download/v#{version}/voiceforge-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "6d2b5cbc53298e6305532de33f3de65c553abbf963f9647d7d99d86f8c760be7"
    end
    on_intel do
      url "https://github.com/humancto/voice-forge/releases/download/v#{version}/voiceforge-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "ccf380a696555166146fd96e8881d27e41d5d905794771f592bd943bdea4f6f3"
    end
  end

  def install
    # The release tarball extracts into voiceforge-<version>-<triple>/.
    # brew lands us inside that dir, so the binary is at the relative
    # path "voiceforge". Glob fallback covers a future layout shift.
    candidate = Pathname.pwd/"voiceforge"
    candidate = Dir["voiceforge-*/voiceforge"].first || "voiceforge" unless candidate.exist?
    bin.install candidate
    pkgshare.install "LICENSE" if File.exist?("LICENSE")
    pkgshare.install "README.md" if File.exist?("README.md")
  end

  def caveats
    <<~EOS
      voiceforge installs only the CLI binary.

      The voice-cloning runtime (~1.7 GB Python + GPT-SoVITS v2) is
      opt-in:

        voiceforge install-cloning

      Pre-rendered voice packs (Peter Griffin, Trump, Musk, Kimmel,
      Neil deGrasse Tyson) work WITHOUT cloning installed:

        voiceforge pack list
        voiceforge pack install peter
        voiceforge play --pack peter --event build_failed

      Wire it into your terminal / git / AI agents:

        voiceforge daemon &              # always-on event recipient
        voiceforge shell-init --install zsh   # auto-react to long commands
        voiceforge install git-hooks          # commit/push/merge events

      Full docs: https://github.com/humancto/voice-forge/blob/main/docs/AGENTS.md

      ───────────────────────────────────────────────────────────
      Note: the binary ships unsigned (Apple Developer ID
      notarization is ROADMAP 5.2.1). On macOS Sonoma+ you may see
      "developer cannot be verified" on first run. To clear:

        xattr -d com.apple.quarantine $(brew --prefix)/bin/voiceforge

      install.sh users get this auto-stripped; brew install does
      not. We'll notarize once we're closer to v1.
    EOS
  end

  test do
    # Belt-and-braces: release-binary.yml's guard-version job already
    # asserts that the binary's --version matches the tag. This test
    # also catches a tarball-misextraction regression for free.
    assert_match "voiceforge #{version}", shell_output("#{bin}/voiceforge --version")
  end
end
