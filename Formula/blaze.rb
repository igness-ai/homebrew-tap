class Blaze < Formula
  desc "Salesforce AI DevOps Agent CLI"
  homepage "https://github.com/igness-ai/blaze-cli"
  version "0.15.0"
  license :cannot_represent

  depends_on :macos

  on_arm do
    url "https://github.com/igness-ai/blaze-cli/releases/download/v0.15.0/blaze-v0.15.0-aarch64-apple-darwin.tar.gz"
    sha256 "8136693ea59d29aefd2b3dfa22c7a5f0cd455e0229de3b70b9f60a7e4dc0a5f7"
  end

  on_intel do
    url "https://github.com/igness-ai/blaze-cli/releases/download/v0.15.0/blaze-v0.15.0-x86_64-apple-darwin.tar.gz"
    sha256 "de27c6cf211a54f37f8b2fb71a89a73f0477595e79d090673e623fbf71476195"
  end

  def install
    bin.install "blaze"
  end

  test do
    system "#{bin}/blaze", "--version"
  end
end
