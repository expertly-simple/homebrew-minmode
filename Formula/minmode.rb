# Homebrew formula for the Minmode CLI (Channel D, EP-0004).
#
# TEMPLATE — rendered by packaging/render.sh from a release's SHA256SUMS.
# The render-time placeholders are substituted so the checksums always
# match the exact attached release artifacts (the TL's single source of truth).
# Do NOT hand-edit checksums; re-render from the release instead.
#
# Installs the standalone SEA CLI binary as `minmode`. No build-from-source:
# the bottle IS the prebuilt per-triple binary, fetched from minmode.dev (not
# the GitHub release — the repo is private, so brew can't reach a release
# asset URL; minmode.dev mirrors the same bytes in the clear for exactly this).
class Minmode < Formula
  desc "Artifact-first orchestrator runtime for AI-assisted software work"
  homepage "https://github.com/expertly-simple/minmode"
  version "0.1.0-alpha.18"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://minmode.dev/dl/v0.1.0-alpha.18/minmode-aarch64-apple-darwin"
      sha256 "317cce3b8fa45e8b4dd198b4a5a6d165d08bbaa57303fe963bf2ba09ecbf52cc"
    end
  end

  on_linux do
    on_intel do
      url "https://minmode.dev/dl/v0.1.0-alpha.18/minmode-x86_64-unknown-linux-gnu"
      sha256 "83e4f7b072af6ea14f69bb2dccf71805570287bbd6b340c5cf440e2c1ff9564e"
    end
  end

  def install
    # The downloaded artifact is the single SEA binary, named per triple on the
    # release; install it under the canonical command name `minmode`.
    bin.install Dir["*"].first => "minmode"
  end

  test do
    assert_match "0.1.0-alpha.18", shell_output("#{bin}/minmode --version")
  end
end
