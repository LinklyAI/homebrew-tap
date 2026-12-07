class Linkly < Formula
  desc "CLI for Linkly AI - search your local documents from the terminal"
  homepage "https://linkly.ai"
  license "Apache-2.0"
  version "1.5.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://updater.linkly.ai/cli/v1.5.0/linkly-aarch64-apple-darwin.tar.gz"
      sha256 "66501de706ef08c66cc84d72c293877e9d6a42e6727758248f2eef543ad1c372"
    else
      url "https://updater.linkly.ai/cli/v1.5.0/linkly-x86_64-apple-darwin.tar.gz"
      sha256 "49191cf85c2aad3913bbd900ef0c1d92756d01834db64ab427d07758beca6e79"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://updater.linkly.ai/cli/v1.5.0/linkly-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ee9d4b29fedd7e117625835bcd417d99661018b401b4923facd2cc736c71db84"
    else
      url "https://updater.linkly.ai/cli/v1.5.0/linkly-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a68e55c5c528c631766a79f721adefa7ee06e3405470239bcfeeaefed0d381f6"
    end
  end

  def install
    bin.install "linkly"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/linkly --version")
  end
end
