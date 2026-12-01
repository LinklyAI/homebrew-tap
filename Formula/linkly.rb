class Linkly < Formula
  desc "CLI for Linkly AI - search your local documents from the terminal"
  homepage "https://linkly.ai"
  license "Apache-2.0"
  version "1.3.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://updater.linkly.ai/cli/v1.3.1/linkly-aarch64-apple-darwin.tar.gz"
      sha256 "c764f8a00520301bd564109129288ff15036c46338fbb13247bce985d29f0d40"
    else
      url "https://updater.linkly.ai/cli/v1.3.1/linkly-x86_64-apple-darwin.tar.gz"
      sha256 "352eacfa79ced77751e9a50c04b82aa7befc2331ac28ea080363172828865f3e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://updater.linkly.ai/cli/v1.3.1/linkly-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5178385d32578ab6fffa8045f2ab4b26915d50f8e4517f243624da6eb00bfbfc"
    else
      url "https://updater.linkly.ai/cli/v1.3.1/linkly-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8cc89f39d59d6184b65e7c90511f7a7e512c2d26c1cedccc767a9a78c7871818"
    end
  end

  def install
    bin.install "linkly"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/linkly --version")
  end
end
