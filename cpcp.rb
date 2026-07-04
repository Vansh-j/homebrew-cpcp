class Cpcp < Formula
  desc "A smarter macOS clipboard copy utility"
  homepage "https://github.com/Vansh-j/CopyCopy"
  url "https://github.com/Vansh-j/CopyCopy/archive/refs/tags/1.0.0.tar.gz"
  sha256 "2b2a8962690d9d4e2838360370e3d7b6a3a2bf1952747264881bb68b2630a198"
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
