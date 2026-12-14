class CoinCli < Formula
  desc "A Rust CLI for the Coinbase Advanced Trade API"
  homepage "https://github.com/HighDesertCode/coin-cli"
  version "0.0.8"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/HighDesertCode/coin-cli/releases/download/v0.0.8/coin-cli-aarch64-apple-darwin.tar.xz"
      sha256 "a103c2348a9b900e98ec0b6994fe94e8387c4ed7c710622ce145cbc758d4842f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/HighDesertCode/coin-cli/releases/download/v0.0.8/coin-cli-x86_64-apple-darwin.tar.xz"
      sha256 "2a435708e2e9871591112b50c3dbc084e7dd8a3258a76f4671ea561229d1ffe6"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/HighDesertCode/coin-cli/releases/download/v0.0.8/coin-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e6d129f46528cf5c4742e2b24ab88a9afa21f5fbdd9e8e4add3cd33c291127ff"
    end
    if Hardware::CPU.intel?
      url "https://github.com/HighDesertCode/coin-cli/releases/download/v0.0.8/coin-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "afbb75d2343a5f689d7913efe678558588c85f0484e8d8344752442dfe4c1ac3"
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
