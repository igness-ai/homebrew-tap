class Blaze < Formula
  desc "Salesforce AI DevOps Agent CLI"
  homepage "https://github.com/igness-ai/blaze-cli"
  version "0.21.0"
  license :cannot_represent

  depends_on :macos

  on_arm do
    url "https://github.com/igness-ai/blaze-cli/releases/download/v0.21.0/blaze-v0.21.0-aarch64-apple-darwin.tar.gz"
    sha256 "169180949554430c38e8dfcb9aafeda2b5823bf5f611c8380787b188d8ed08dc"
  end

  on_intel do
    url "https://github.com/igness-ai/blaze-cli/releases/download/v0.21.0/blaze-v0.21.0-x86_64-apple-darwin.tar.gz"
    sha256 "0023308bebc1107d80804de4cf8935a71e58265a298097a6f2d69ff6a94aec47"
  end

  def install
    bin.install "blaze"
  end

  test do
    system "#{bin}/blaze", "--version"
  end
end
