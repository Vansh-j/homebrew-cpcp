class Cpcp < Formula
  desc "A smarter macOS clipboard copy utility"
  homepage "https://github.com/Vansh-j/CopyCopy"
  url "https://github.com/Vansh-j/CopyCopy/archive/refs/tags/1.0.0.tar.gz"
  sha256 "PASTE_YOUR_SHA256_HASH_HERE"
  license "MIT"

  depends_on xcode: ["15.0", :build]
  depends_on :macos

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release"
    bin.install ".build/release/cpcp"
  end

  test do
    system "#{bin}/cpcp", "--help"
  end
end