class Linkly < Formula
  desc "CLI for Linkly AI - search your local documents from the terminal"
  homepage "https://linkly.ai"
  license "Apache-2.0"
  version "1.6.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://updater.linkly.ai/cli/v1.6.0/linkly-aarch64-apple-darwin.tar.gz"
      sha256 "5c3cdcb07d76dd1f1342544cc1a375b27ec5483cedf5314cc2563e18edd93ed1"
    else
      url "https://updater.linkly.ai/cli/v1.6.0/linkly-x86_64-apple-darwin.tar.gz"
      sha256 "73f7a439aafbce45e921d7a4d2dc9cd24564dc2abbec326778aabfcbae37fff8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://updater.linkly.ai/cli/v1.6.0/linkly-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e8cffa019a9e0493dfa6ca2615d1db04989e9fb5155887db7848211e24c23cd2"
    else
      url "https://updater.linkly.ai/cli/v1.6.0/linkly-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d94dfcb55869b10e29ae8d23ace763a80bc8f0afe86eab405d262ff607b0a7d9"
    end
  end

  def install
    bin.install "linkly"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/linkly --version")
  end
end
