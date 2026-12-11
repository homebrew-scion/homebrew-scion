# Generated from the SHA256SUMS of release v0.5.0-preview.1 by
# scripts/release/update-homebrew-formula.sh in https://github.com/GoogleCloudPlatform/scion.
# Do not edit by hand: the next release overwrites this file.
class Scion < Formula
  desc "Orchestrate concurrent LLM code agents in containers"
  homepage "https://github.com/GoogleCloudPlatform/scion"
  version "0.5.0-preview.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/GoogleCloudPlatform/scion/releases/download/v0.5.0-preview.1/scion-darwin-arm64.tar.gz"
      sha256 "b0489dc548ff54201f17b3cf628efa5aa94f8f9e74da4f2f760aaff1bfa82312"
    end
    on_intel do
      url "https://github.com/GoogleCloudPlatform/scion/releases/download/v0.5.0-preview.1/scion-darwin-amd64.tar.gz"
      sha256 "27c40c31943cee3e3435db6ba8cc58f834597bbcb7fe84875714b0177d82252e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GoogleCloudPlatform/scion/releases/download/v0.5.0-preview.1/scion-linux-arm64.tar.gz"
      sha256 "4e2de8f3e65944900925ed4e5fe77ccc043f2a5bcceed6b83adfdfb6770ca60c"
    end
    on_intel do
      url "https://github.com/GoogleCloudPlatform/scion/releases/download/v0.5.0-preview.1/scion-linux-amd64.tar.gz"
      sha256 "71266fddfc85f3474e98cf89dda26b19d768f65245b2cc2bf3d3a2fd3fbe2b1f"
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
        ghcr.io/homebrew-scion/scion-claude:v0.5.0-preview.1
      This version of Scion pulls the images tagged with its own version.
    EOS
    if OS.linux?
      text += <<~EOS

        On Linux, Homebrew installs its own gcc, once for all formulae, when
        the system glibc is older than 2.39 or libstdc++ is older than
        6.0.33, and its own glibc as well when glibc is older than 2.39.
        Scion is a static binary and does not use them.
        On such hosts you can install the release tarball instead:
          https://github.com/GoogleCloudPlatform/scion/releases/tag/v0.5.0-preview.1
      EOS
    end
    text
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scion version")
  end
end
