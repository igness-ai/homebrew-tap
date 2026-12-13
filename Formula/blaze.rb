class Blaze < Formula
  desc "Salesforce AI DevOps Agent CLI"
  homepage "https://github.com/igness-ai/blaze-cli"
  version "0.18.0"
  license :cannot_represent

  depends_on :macos

  on_arm do
    url "https://github.com/igness-ai/blaze-cli/releases/download/v0.18.0/blaze-v0.18.0-aarch64-apple-darwin.tar.gz"
    sha256 "dfae7a9a135dfe684bceeeb8b29fc11b2ba894765597e02e2dafdbb092d3192e"
  end

  on_intel do
    url "https://github.com/igness-ai/blaze-cli/releases/download/v0.18.0/blaze-v0.18.0-x86_64-apple-darwin.tar.gz"
    sha256 "5b7c8f52fc1ca981cb4768a479296c9d9b1c08affd8962a75731543a31e6e0e6"
  end

  def install
    bin.install "blaze"
  end

  test do
    system "#{bin}/blaze", "--version"
  end
end
