class Blaze < Formula
  desc "Salesforce AI DevOps Agent CLI"
  homepage "https://github.com/igness-ai/blaze-cli"
  version "0.23.0"
  license :cannot_represent

  depends_on :macos

  on_arm do
    url "https://github.com/igness-ai/blaze-cli/releases/download/v0.23.0/blaze-v0.23.0-aarch64-apple-darwin.tar.gz"
    sha256 "efdf3ba674b8b736680459d88852420b23a6130991b82b38abc96cf79cb83b34"
  end

  on_intel do
    url "https://github.com/igness-ai/blaze-cli/releases/download/v0.23.0/blaze-v0.23.0-x86_64-apple-darwin.tar.gz"
    sha256 "5a2a364ce94599e5cfd974f93862d6ef7a4e77754f0305ef20f537c7613dbd4e"
  end

  def install
    bin.install "blaze"
  end

  test do
    system "#{bin}/blaze", "--version"
  end
end
