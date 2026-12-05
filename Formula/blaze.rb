class Blaze < Formula
  desc "Salesforce AI DevOps Agent CLI"
  homepage "https://github.com/igness-ai/blaze-cli"
  version "0.16.0"
  license :cannot_represent

  depends_on :macos

  on_arm do
    url "https://github.com/igness-ai/blaze-cli/releases/download/v0.16.0/blaze-v0.16.0-aarch64-apple-darwin.tar.gz"
    sha256 "c2ec403c8128c0f99e4fe45b1b7d518aa5541ac99da96677fbdf30c1654d9f38"
  end

  on_intel do
    url "https://github.com/igness-ai/blaze-cli/releases/download/v0.16.0/blaze-v0.16.0-x86_64-apple-darwin.tar.gz"
    sha256 "21f8a1917d7a2425d7298af7aaba121aba30a6b2440cf2fcbc56ed4185ce95ed"
  end

  def install
    bin.install "blaze"
  end

  test do
    system "#{bin}/blaze", "--version"
  end
end
