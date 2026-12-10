class Linkly < Formula
  desc "CLI for Linkly AI - search your local documents from the terminal"
  homepage "https://linkly.ai"
  license "Apache-2.0"
  version "1.5.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://updater.linkly.ai/cli/v1.5.1/linkly-aarch64-apple-darwin.tar.gz"
      sha256 "f39e8d8a7a7a204ff8018bc1f31e592b24f1cdea0fa57ca136f505e588c9a85e"
    else
      url "https://updater.linkly.ai/cli/v1.5.1/linkly-x86_64-apple-darwin.tar.gz"
      sha256 "9f66278866ab66e43e475cecc5a8114bdfa2559771ef9d6a679df1f738890d46"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://updater.linkly.ai/cli/v1.5.1/linkly-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9f579218165e767b1fb02216c565c65e0d98148f544bdd0e6297706f5ef853a7"
    else
      url "https://updater.linkly.ai/cli/v1.5.1/linkly-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6fe890a42a5756ce2ea1ccfd8d205d37a0f901bc033c5faba53fe27c7b91e412"
    end
  end

  def install
    bin.install "linkly"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/linkly --version")
  end
end
