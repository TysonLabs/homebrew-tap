class Lazyide < Formula
  desc "Lightweight terminal-native IDE built with Rust and ratatui"
  homepage "https://github.com/TysonLabs/lazyide"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TysonLabs/lazyide/releases/download/v0.5.0/lazyide-macos-aarch64.tar.gz"
      sha256 "7e0c7954128bd7d26d85f3bb79943ba563e955533ca2f98e8e95bee6d1d93a84"
    else
      url "https://github.com/TysonLabs/lazyide/releases/download/v0.5.0/lazyide-macos-x86_64.tar.gz"
      sha256 "c5ea4ffda00b62511a78dcbd180944b4556e8c2eff711368c6739f905d013b95"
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
