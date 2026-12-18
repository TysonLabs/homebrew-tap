class Lazyide < Formula
  desc "Lightweight terminal-native IDE built with Rust and ratatui"
  homepage "https://github.com/TysonLabs/lazyide"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TysonLabs/lazyide/releases/download/v0.6.0/lazyide-macos-aarch64.tar.gz"
      sha256 "5ff2355e2658ba06843ded2f0231a633656a2390aa00b15f270c378f4771bb03"
    else
      url "https://github.com/TysonLabs/lazyide/releases/download/v0.6.0/lazyide-macos-x86_64.tar.gz"
      sha256 "111f4f8067747cbc8da54aedb526d0570e1e25e68b1044f505305e6dea4daf92"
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
