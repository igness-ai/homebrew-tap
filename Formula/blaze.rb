class Blaze < Formula
  desc "Salesforce AI DevOps Agent CLI"
  homepage "https://github.com/igness-ai/blaze-cli"
  version "0.17.0"
  license :cannot_represent

  depends_on :macos

  on_arm do
    url "https://github.com/igness-ai/blaze-cli/releases/download/v0.17.0/blaze-v0.17.0-aarch64-apple-darwin.tar.gz"
    sha256 "23e1d06463123672c7d2545b5666a7dafad896cbb1fc617c796fc6ac58c32849"
  end

  on_intel do
    url "https://github.com/igness-ai/blaze-cli/releases/download/v0.17.0/blaze-v0.17.0-x86_64-apple-darwin.tar.gz"
    sha256 "361f2173baa5f4613248ca543a4cd25f9104c2f8d19baf1b3b4ba661dc3c11cb"
  end

  def install
    bin.install "blaze"
  end

  test do
    system "#{bin}/blaze", "--version"
  end
end
