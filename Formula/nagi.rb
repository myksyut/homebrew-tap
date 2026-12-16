# Release のバイナリを入れる formula（ビルドはしない）。nagi の scripts/homebrew-formula.sh が書き出す
class Nagi < Formula
  desc "Terminal TODO app (TUI and CLI); works offline, syncs to the cloud when logged in"
  homepage "https://github.com/myksyut/nagi"
  version "0.1.79"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/myksyut/nagi/releases/download/tui-v0.1.79/nagi-aarch64-apple-darwin.tar.gz"
      sha256 "726bc4b7be03521b1380185c6550a881a98da74f62bb78656a206c5cf9f64c86"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/myksyut/nagi/releases/download/tui-v0.1.79/nagi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a05d9ded837781724f6d5995f253d4fcb4b48d7e7e7603f96cf0d738f96095e1"
    end
  end

  def install
    bin.install "nagi"
  end

  test do
    assert_match "nagi 0.1.79", shell_output("#{bin}/nagi --version")
  end
end
