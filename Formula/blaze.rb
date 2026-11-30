class Blaze < Formula
  desc "Salesforce AI DevOps Agent CLI"
  homepage "https://github.com/igness-ai/blaze-cli"
  version "0.14.0"
  license :cannot_represent

  depends_on :macos

  on_arm do
    url "https://github.com/igness-ai/blaze-cli/releases/download/v0.14.0/blaze-v0.14.0-aarch64-apple-darwin.tar.gz"
    sha256 "b782c8dace8d3826e3ea27a041033f4ffadc21d908288cf2bc08264196e83412"
  end

  on_intel do
    url "https://github.com/igness-ai/blaze-cli/releases/download/v0.14.0/blaze-v0.14.0-x86_64-apple-darwin.tar.gz"
    sha256 "7ca6d032cb70fd3b122c7702a2cd90a82a539a6250c5d73e0c89f59df29aa325"
  end

  def install
    bin.install "blaze"
  end

  test do
    system "#{bin}/blaze", "--version"
  end
end
