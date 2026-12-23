class Lazyide < Formula
  desc "Lightweight terminal-native IDE built with Rust and ratatui"
  homepage "https://github.com/TysonLabs/lazyide"
  version "0.6.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TysonLabs/lazyide/releases/download/v0.6.1/lazyide-macos-aarch64.tar.gz"
      sha256 "c48102d7fc58c1015b5980c9fad3ac1bfe165d947404392a463ba6497af2d743"
    else
      url "https://github.com/TysonLabs/lazyide/releases/download/v0.6.1/lazyide-macos-x86_64.tar.gz"
      sha256 "6dd5c50cdfd30e8c82e5c27e70e69b0a675505d5343c3fbf8dbf698d5ed38fbb"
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
