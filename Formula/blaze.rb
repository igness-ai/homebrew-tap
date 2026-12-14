class Blaze < Formula
  desc "Salesforce AI DevOps Agent CLI"
  homepage "https://github.com/igness-ai/blaze-cli"
  version "0.19.0"
  license :cannot_represent

  depends_on :macos

  on_arm do
    url "https://github.com/igness-ai/blaze-cli/releases/download/v0.19.0/blaze-v0.19.0-aarch64-apple-darwin.tar.gz"
    sha256 "8d4f446b1a1f51858ae3e1caad6475416cf66d3990e692579a7be9a968901cc0"
  end

  on_intel do
    url "https://github.com/igness-ai/blaze-cli/releases/download/v0.19.0/blaze-v0.19.0-x86_64-apple-darwin.tar.gz"
    sha256 "e0e2ece4b577afc49ce4b27484f09fd5d41b767e9095aaadeb15a819c9db073a"
  end

  def install
    bin.install "blaze"
  end

  test do
    system "#{bin}/blaze", "--version"
  end
end
