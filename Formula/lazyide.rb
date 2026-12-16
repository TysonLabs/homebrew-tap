class Lazyide < Formula
  desc "Lightweight terminal-native IDE built with Rust and ratatui"
  homepage "https://github.com/TysonLabs/lazyide"
  version "0.4.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TysonLabs/lazyide/releases/download/v0.4.2/lazyide-macos-aarch64.tar.gz"
      sha256 "8c97cc3af3bcc96fe92c1e68ad70b275820f054c84384b564956e9335a1c8a1f"
    else
      url "https://github.com/TysonLabs/lazyide/releases/download/v0.4.2/lazyide-macos-x86_64.tar.gz"
      sha256 "1b41f5f09aedb49ba89695eb5bc22575ddd538121bf7eb631155844c59c5f373"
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
