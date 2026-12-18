class Lazyide < Formula
  desc "Lightweight terminal-native IDE built with Rust and ratatui"
  homepage "https://github.com/TysonLabs/lazyide"
  version "0.5.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TysonLabs/lazyide/releases/download/v0.5.1/lazyide-macos-aarch64.tar.gz"
      sha256 "d8c2fb249c9af531a75fd37fc6f96be0b70bd26127c207b60357e7015cf6cef8"
    else
      url "https://github.com/TysonLabs/lazyide/releases/download/v0.5.1/lazyide-macos-x86_64.tar.gz"
      sha256 "8612af3f96439c84a8617b8e9e1a1ce1739c3b36e4ba3d067df828199c1b7fca"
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
