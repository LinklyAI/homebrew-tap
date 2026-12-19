class Linkly < Formula
  desc "CLI for Linkly AI - search your local documents from the terminal"
  homepage "https://linkly.ai"
  license "Apache-2.0"
  version "1.7.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://updater.linkly.ai/cli/v1.7.0/linkly-aarch64-apple-darwin.tar.gz"
      sha256 "2a3c1552d83117b6165b5b7a3ab627cd057e0bffb31087de1bb5f518f929e526"
    else
      url "https://updater.linkly.ai/cli/v1.7.0/linkly-x86_64-apple-darwin.tar.gz"
      sha256 "7620f363a654dcce5968c16ed13021d8c7b439928dd72b8ba658e8e12f4e26c0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://updater.linkly.ai/cli/v1.7.0/linkly-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b0463a1ef8544dfc126fac586cafb91d215cd5cc1ace9e4a428a95fa9b204417"
    else
      url "https://updater.linkly.ai/cli/v1.7.0/linkly-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "820f58f931831a6957283af47074e8b579b632024ac7486311a6f14b7187b965"
    end
  end

  def install
    bin.install "linkly"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/linkly --version")
  end
end
