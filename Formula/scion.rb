# Generated from the SHA256SUMS of release v0.5.0-preview.2 by
# scripts/release/update-homebrew-formula.sh in https://github.com/GoogleCloudPlatform/scion.
# Do not edit by hand: the next release overwrites this file.
class Scion < Formula
  desc "Orchestrate concurrent LLM code agents in containers"
  homepage "https://github.com/GoogleCloudPlatform/scion"
  version "0.5.0-preview.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/GoogleCloudPlatform/scion/releases/download/v0.5.0-preview.2/scion-darwin-arm64.tar.gz"
      sha256 "312091e44a9ba715dd9773e0a8226d352a5ddbfe125350de6bff1552e943d344"
    end
    on_intel do
      url "https://github.com/GoogleCloudPlatform/scion/releases/download/v0.5.0-preview.2/scion-darwin-amd64.tar.gz"
      sha256 "df26b0e03f3bffec46a37c331782839cbefc549a0b058d661587bc1543f89377"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GoogleCloudPlatform/scion/releases/download/v0.5.0-preview.2/scion-linux-arm64.tar.gz"
      sha256 "3f15fd0f08d0370683623c454b3f864735428c9dbfcf1d2015fcefb360376736"
    end
    on_intel do
      url "https://github.com/GoogleCloudPlatform/scion/releases/download/v0.5.0-preview.2/scion-linux-amd64.tar.gz"
      sha256 "09215f22cde56016d371f50827553654065b8ea00af8abebe7dd587112db0d87"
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
        ghcr.io/homebrew-scion/scion-claude:v0.5.0-preview.2
      This version of Scion pulls the images tagged with its own version.
    EOS
    if OS.linux?
      text += <<~EOS

        On Linux, Homebrew installs its own gcc, once for all formulae, when
        the system glibc is older than 2.39 or libstdc++ is older than
        6.0.33, and its own glibc as well when glibc is older than 2.39.
        Scion is a static binary and does not use them.
        On such hosts you can install the release tarball instead:
          https://github.com/GoogleCloudPlatform/scion/releases/tag/v0.5.0-preview.2
      EOS
    end
    text
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scion version")
  end
end
