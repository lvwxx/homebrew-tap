# Homebrew formula 模板。release workflow 会替换 0.1.0 和 8e089b18847c365f5c1d1e8afc0ec64089a9f2566c75bfb9e12f297007c6020c，
# 写到 lvwxx/homebrew-tap 的 Formula/clr.rb。
class Clr < Formula
  desc "Disk cleanup CLI for macOS"
  homepage "https://github.com/lvwxx/clear"
  url "https://github.com/lvwxx/clear/releases/download/v0.1.0/clr-macos-universal.tar.gz"
  version "0.1.0"
  sha256 "8e089b18847c365f5c1d1e8afc0ec64089a9f2566c75bfb9e12f297007c6020c"

  depends_on :macos

  def install
    bin.install "clr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clr --version")
  end
end
