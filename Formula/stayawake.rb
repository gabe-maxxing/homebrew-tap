class Stayawake < Formula
  desc "Command-line switch for macOS sleep"
  homepage "https://github.com/Gabriellvl/stayawake"
  url "https://github.com/Gabriellvl/stayawake/releases/download/v1.1.0/stayawake"
  version "1.1.0"
  sha256 "08985539ff3c7d881a695d3aaf4d7cb039803b79149e9f29fa7d2332cb9e8c4b"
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
