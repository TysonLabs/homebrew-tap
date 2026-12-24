class Lazyide < Formula
  desc "Lightweight terminal-native IDE built with Rust and ratatui"
  homepage "https://github.com/TysonLabs/lazyide"
  version "0.6.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TysonLabs/lazyide/releases/download/v0.6.2/lazyide-macos-aarch64.tar.gz"
      sha256 "1db9bba69542131afc1f2e9188ea34d269aa9e9c3e3298207d9af8eb69332ae8"
    else
      url "https://github.com/TysonLabs/lazyide/releases/download/v0.6.2/lazyide-macos-x86_64.tar.gz"
      sha256 "177def75ecae81677e6d8e2b5ad0de7bbb2a0a728bd6b884b1c4ef7533e1ccb4"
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
