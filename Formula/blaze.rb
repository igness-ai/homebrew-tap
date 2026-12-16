class Blaze < Formula
  desc "Salesforce AI DevOps Agent CLI"
  homepage "https://github.com/igness-ai/blaze-cli"
  version "0.20.0"
  license :cannot_represent

  depends_on :macos

  on_arm do
    url "https://github.com/igness-ai/blaze-cli/releases/download/v0.20.0/blaze-v0.20.0-aarch64-apple-darwin.tar.gz"
    sha256 "35d5a8b716280f3401eae3516ea5c3bbea26127e9da7b2deaa4d094ddcd6e471"
  end

  on_intel do
    url "https://github.com/igness-ai/blaze-cli/releases/download/v0.20.0/blaze-v0.20.0-x86_64-apple-darwin.tar.gz"
    sha256 "175e0f0474ecce43698ce69c1e7417247e54888d9cefa76d60d8bbb2bbeb3041"
  end

  def install
    bin.install "blaze"
  end

  test do
    system "#{bin}/blaze", "--version"
  end
end
