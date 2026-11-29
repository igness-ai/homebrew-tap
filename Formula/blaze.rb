class Blaze < Formula
  desc "Salesforce AI DevOps Agent CLI"
  homepage "https://github.com/igness-ai/blaze-cli"
  version "0.13.0"
  license :cannot_represent

  depends_on :macos

  on_arm do
    url "https://github.com/igness-ai/blaze-cli/releases/download/v0.13.0/blaze-v0.13.0-aarch64-apple-darwin.tar.gz"
    sha256 "65f032b013e4f04886c06624b067d080ac45d8cb2ec10ab4090c711beac77bc5"
  end

  on_intel do
    url "https://github.com/igness-ai/blaze-cli/releases/download/v0.13.0/blaze-v0.13.0-x86_64-apple-darwin.tar.gz"
    sha256 "0dc1ab4d49831cb213df2bb51502bab2a68fb5c599a2b6c4136578f3671064ae"
  end

  def install
    bin.install "blaze"
  end

  test do
    system "#{bin}/blaze", "--version"
  end
end
