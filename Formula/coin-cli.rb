class CoinCli < Formula
  desc "A Rust CLI for the Coinbase Advanced Trade API"
  homepage "https://github.com/HighDesertCode/coin-cli"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/HighDesertCode/coin-cli/releases/download/v0.1.0/coin-cli-aarch64-apple-darwin.tar.xz"
      sha256 "d82c312ee9034d88caede19ca03ef7efea54d87ec92e8158106dfaf8f1d98985"
    end
    if Hardware::CPU.intel?
      url "https://github.com/HighDesertCode/coin-cli/releases/download/v0.1.0/coin-cli-x86_64-apple-darwin.tar.xz"
      sha256 "395593df3d682ab2364d3b71e1b02206e4505988c881dd11b326b64df9d62018"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/HighDesertCode/coin-cli/releases/download/v0.1.0/coin-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e55eb79711be400f7fbffa1ffc37237aee3a7ab3a9b9945f3bbae33730374016"
    end
    if Hardware::CPU.intel?
      url "https://github.com/HighDesertCode/coin-cli/releases/download/v0.1.0/coin-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "4edac2d4c1e572666dfdc9081fe86204ab384578311f73cc5afcc650ab7b2ee9"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":              {},
    "aarch64-unknown-linux-gnu":         {},
    "x86_64-apple-darwin":               {},
    "x86_64-pc-windows-gnu":             {},
    "x86_64-unknown-linux-gnu":          {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "coin"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "coin"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "coin"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "coin"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
