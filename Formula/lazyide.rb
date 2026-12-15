class Lazyide < Formula
  desc "Lightweight terminal-native IDE built with Rust and ratatui"
  homepage "https://github.com/TysonLabs/lazyide"
  version "0.4.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TysonLabs/lazyide/releases/download/v0.4.1/lazyide-macos-aarch64.tar.gz"
      sha256 "5f97bcd53d49ac51012d9e6a1ee1710cece33e99f7f7077bd64f31bcb8acbf17"
    else
      url "https://github.com/TysonLabs/lazyide/releases/download/v0.4.1/lazyide-macos-x86_64.tar.gz"
      sha256 "5e69bd4940bc533bdc9c67155e61933a2109dc613e4807061ee43eeac09cab9e"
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
