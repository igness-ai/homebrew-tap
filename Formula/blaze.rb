class Blaze < Formula
  desc "Salesforce AI DevOps Agent CLI"
  homepage "https://github.com/igness-ai/blaze-cli"
  version "0.12.0"
  license :cannot_represent

  depends_on :macos

  on_arm do
    url "https://github.com/igness-ai/blaze-cli/releases/download/v0.12.0/blaze-v0.12.0-aarch64-apple-darwin.tar.gz"
    sha256 "9c2b078bba346d974e867f2bd9ac595f45f789a2da9ba789d42845752e9b33a9"
  end

  on_intel do
    url "https://github.com/igness-ai/blaze-cli/releases/download/v0.12.0/blaze-v0.12.0-x86_64-apple-darwin.tar.gz"
    sha256 "174b1acaf1a66cddbb2ff241e57f73e02a5f7d20eb30de1c4fd245b205609bc2"
  end

  def install
    bin.install "blaze"
  end

  test do
    system "#{bin}/blaze", "--version"
  end
end
