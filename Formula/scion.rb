# Generated from the SHA256SUMS of release v0.4.0-preview.6 by
# scripts/release/update-homebrew-formula.sh in https://github.com/GoogleCloudPlatform/scion.
# Do not edit by hand: the next release overwrites this file.
class Scion < Formula
  desc "Orchestrate concurrent LLM code agents in containers"
  homepage "https://github.com/GoogleCloudPlatform/scion"
  version "0.4.0-preview.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/GoogleCloudPlatform/scion/releases/download/v0.4.0-preview.6/scion-darwin-arm64.tar.gz"
      sha256 "26efa50670a01bc72fdad415dfe4ecf73ef0d96355c23b6ffb9291e7e4a5b0af"
    end
    on_intel do
      url "https://github.com/GoogleCloudPlatform/scion/releases/download/v0.4.0-preview.6/scion-darwin-amd64.tar.gz"
      sha256 "330c282a6203d3e785f649b43c099a75aabe0b7d7aa398f8c980476af3fb2c97"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GoogleCloudPlatform/scion/releases/download/v0.4.0-preview.6/scion-linux-arm64.tar.gz"
      sha256 "edfdc848d65d06817edb129c14ccc20b2dc5d1216250d71775fa4ad319a31481"
    end
    on_intel do
      url "https://github.com/GoogleCloudPlatform/scion/releases/download/v0.4.0-preview.6/scion-linux-amd64.tar.gz"
      sha256 "cc3d5029307dfb82f217645020d3a1cd8767d71f09c3838f6e9dcf452885d502"
    end
  end

  def install
    bin.install "scion"
  end

  def caveats
    text = <<~EOS
      To set up Scion, start the workstation server:
        scion server start
      On first start it opens the onboarding wizard, which checks your
      container runtime and sets the image registry.

      If a server was already running, restart it to use the new binary:
        scion server restart

      Container images for this release are published with the release tag,
      for example:
        ghcr.io/homebrew-scion/scion-claude:v0.4.0-preview.6
      This version of Scion pulls the images tagged with its own version.
    EOS
    if OS.linux?
      text += <<~EOS

        On Linux, Homebrew installs its own gcc, once for all formulae, when
        the system glibc is older than 2.39 or libstdc++ is older than
        6.0.33, and its own glibc as well when glibc is older than 2.39.
        Scion is a static binary and does not use them.
        On such hosts you can install the release tarball instead:
          https://github.com/GoogleCloudPlatform/scion/releases/tag/v0.4.0-preview.6
      EOS
    end
    text
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scion version")
  end
end
