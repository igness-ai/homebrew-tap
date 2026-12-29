class Blaze < Formula
  desc "Salesforce AI DevOps Agent CLI"
  homepage "https://github.com/igness-ai/blaze-cli"
  version "0.22.0"
  license :cannot_represent

  depends_on :macos

  on_arm do
    url "https://github.com/igness-ai/blaze-cli/releases/download/v0.22.0/blaze-v0.22.0-aarch64-apple-darwin.tar.gz"
    sha256 "7a2584f76d2d7687f91141ca5ff94535e02e5a93252623e3ff751d4b2f9dd6d2"
  end

  on_intel do
    url "https://github.com/igness-ai/blaze-cli/releases/download/v0.22.0/blaze-v0.22.0-x86_64-apple-darwin.tar.gz"
    sha256 "7621df8c0e79c2e378dcbf99c904aabaa92225eef9fdc81f645757c522c2cd22"
  end

  def install
    bin.install "blaze"
  end

  test do
    system "#{bin}/blaze", "--version"
  end
end
