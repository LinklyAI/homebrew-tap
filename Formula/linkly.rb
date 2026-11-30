class Linkly < Formula
  desc "CLI for Linkly AI - search your local documents from the terminal"
  homepage "https://linkly.ai"
  license "Apache-2.0"
  version "1.3.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://updater.linkly.ai/cli/v1.3.0/linkly-aarch64-apple-darwin.tar.gz"
      sha256 "c86370e32036c525cd4e67c3f71d54546cf5e275ee6f3368cf9d04a9bcf5d68a"
    else
      url "https://updater.linkly.ai/cli/v1.3.0/linkly-x86_64-apple-darwin.tar.gz"
      sha256 "74772bcdc52435304c9c9c139d38d194fd7c653eb9e00985f9df8cc46e68a105"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://updater.linkly.ai/cli/v1.3.0/linkly-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aacfcbae3ce5a1090d91f6020b3b020a87693d944f0a913ef2c5ae42d071c55f"
    else
      url "https://updater.linkly.ai/cli/v1.3.0/linkly-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "62b98d37bbb3b9eee1d3daae73dd99a3af3c68dbfd1b686664f4ceb8efbee9aa"
    end
  end

  def install
    bin.install "linkly"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/linkly --version")
  end
end
