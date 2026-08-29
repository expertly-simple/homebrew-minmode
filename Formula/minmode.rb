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
  version "0.1.0-alpha.17"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://minmode.dev/dl/v0.1.0-alpha.17/minmode-aarch64-apple-darwin"
      sha256 "ca7cf600f0f3ad53fee49edf394b07bad09ba52ec4fade3e8f9c4f19363de16c"
    end
  end

  on_linux do
    on_intel do
      url "https://minmode.dev/dl/v0.1.0-alpha.17/minmode-x86_64-unknown-linux-gnu"
      sha256 "597c3bf2cc0a1c0124db2048a458ee8d35dfcb590b33a3a410fa231c9653fd47"
    end
  end

  def install
    # The downloaded artifact is the single SEA binary, named per triple on the
    # release; install it under the canonical command name `minmode`.
    bin.install Dir["*"].first => "minmode"
  end

  test do
    assert_match "0.1.0-alpha.17", shell_output("#{bin}/minmode --version")
  end
end
