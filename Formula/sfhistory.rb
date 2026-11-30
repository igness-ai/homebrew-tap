class Sfhistory < Formula
  desc "Salesforce Time Machine — git-native rollback for AI-driven development"
  homepage "https://github.com/igness-ai/sfhistory"
  version "0.5.2"
  license :cannot_represent

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/igness-ai/sfhistory/releases/download/v0.5.2/sfhistory-v0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "ef85904d016dee15c67ffe6a9b74d335bc05f6761051368ba325325715ed1773"
    else
      url "https://github.com/igness-ai/sfhistory/releases/download/v0.5.2/sfhistory-v0.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "b67d73a6d53bb35fa98fb6351df862c5cf10deadcfaee9f1c3ea7c5c7cf4698b"
    end
  end

  def install
    bin.install "sfhistory"
  end

  test do
    system "#{bin}/sfhistory", "--version"
  end
end
