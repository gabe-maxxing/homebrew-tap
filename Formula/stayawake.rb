class Stayawake < Formula
  desc "Command-line switch for macOS sleep"
  homepage "https://github.com/gabe-maxxing/stayawake"
  url "https://github.com/gabe-maxxing/stayawake/releases/download/v1.2.0/stayawake"
  version "1.2.0"
  sha256 "2f035d48190c0d3abc785affcff78773e72f978fd88df3884fb477261809bcbb"
  license "MIT"

  depends_on :macos

  def install
    bin.install "stayawake"
  end

  test do
    assert_equal "stayawake #{version}", shell_output("#{bin}/stayawake --version").strip
    assert_match(/\A(?:ON|OFF) /, shell_output("#{bin}/stayawake status"))
  end
end
