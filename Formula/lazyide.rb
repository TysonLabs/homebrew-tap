class Lazyide < Formula
  desc "Lightweight terminal-native IDE built with Rust and ratatui"
  homepage "https://github.com/TysonLabs/lazyide"
  version "0.6.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TysonLabs/lazyide/releases/download/v0.6.3/lazyide-macos-aarch64.tar.gz"
      sha256 "6f57c0ada71f15840775e50edfd9bc23ef21ce937ec385d0971f872bca4707bc"
    else
      url "https://github.com/TysonLabs/lazyide/releases/download/v0.6.3/lazyide-macos-x86_64.tar.gz"
      sha256 "63deb1d112da11f1d0a89cb39378b1be4b3821131484b3a3908b62e7fd72e881"
    end
  end

  def install
    bin.install "lazyide"
  end

  def caveats
    <<~EOS
      Optional tools for full functionality:
        brew install ripgrep        # project-wide search (Ctrl+Shift+F)
        rustup component add rust-analyzer  # LSP for Rust files

      Run `lazyide --setup` to check and install missing tools.
    EOS
  end

  test do
    assert_match "Usage: lazyide", shell_output("#{bin}/lazyide --help")
  end
end
