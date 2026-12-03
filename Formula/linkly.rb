class Linkly < Formula
  desc "CLI for Linkly AI - search your local documents from the terminal"
  homepage "https://linkly.ai"
  license "Apache-2.0"
  version "1.4.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://updater.linkly.ai/cli/v1.4.0/linkly-aarch64-apple-darwin.tar.gz"
      sha256 "9f320ff9854ddaeedb156a2c039689546976365ba49b82bd4970b588116672a3"
    else
      url "https://updater.linkly.ai/cli/v1.4.0/linkly-x86_64-apple-darwin.tar.gz"
      sha256 "276efcc1b4319dc6ebbe93ceac093d1a96db0796b54d15b61c24e2d138965bd5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://updater.linkly.ai/cli/v1.4.0/linkly-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "96f968eb5ca2840c2aeba4a5c1255d879ce80fb06506ecb3892a326527d95e5d"
    else
      url "https://updater.linkly.ai/cli/v1.4.0/linkly-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e1ecd806a87cd656c6380323a6d1c93a0b5a5a96145d769f97ede3f2a9b34eff"
    end
  end

  def install
    bin.install "linkly"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/linkly --version")
  end
end
