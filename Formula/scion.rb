# Generated from the SHA256SUMS of release v0.4.0-preview.5 by
# scripts/release/update-homebrew-formula.sh in https://github.com/GoogleCloudPlatform/scion.
# Do not edit by hand: the next release overwrites this file.
class Scion < Formula
  desc "Orchestrate concurrent LLM code agents in containers"
  homepage "https://github.com/GoogleCloudPlatform/scion"
  version "0.4.0-preview.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/GoogleCloudPlatform/scion/releases/download/v0.4.0-preview.5/scion-darwin-arm64.tar.gz"
      sha256 "08e6d1fea2dac0451d8684dbda19e988dc6fb03436834d984b9fdbbce6f44ba0"
    end
    on_intel do
      url "https://github.com/GoogleCloudPlatform/scion/releases/download/v0.4.0-preview.5/scion-darwin-amd64.tar.gz"
      sha256 "cb8e56c88f26ff8d4dc009d833f452c4d975de4d38211f3a2c57eae845703c1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GoogleCloudPlatform/scion/releases/download/v0.4.0-preview.5/scion-linux-arm64.tar.gz"
      sha256 "a1fb31b2fed7af139dcf7d55a34a24fb7096c9026f6e7f8b0972addde94cd81b"
    end
    on_intel do
      url "https://github.com/GoogleCloudPlatform/scion/releases/download/v0.4.0-preview.5/scion-linux-amd64.tar.gz"
      sha256 "156b3fe2c4c60f7d8d9e0489c80e6ada441029d31e6566157611f7c04e0984a6"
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
        ghcr.io/homebrew-scion/scion-claude:v0.4.0-preview.5
      This version of Scion pulls the images tagged with its own version.
    EOS
    if OS.linux?
      text += <<~EOS

        On Linux, Homebrew installs its own gcc, once for all formulae, when
        the system glibc is older than 2.39 or libstdc++ is older than
        6.0.33, and its own glibc as well when glibc is older than 2.39.
        Scion is a static binary and does not use them.
        On such hosts you can install the release tarball instead:
          https://github.com/GoogleCloudPlatform/scion/releases/tag/v0.4.0-preview.5
      EOS
    end
    text
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scion version")
  end
end
