class Blockwatch < Formula
  desc "Cross-file drift checker and codebase hygiene linter that keeps code, configs, and documentation in sync"
  homepage "https://blockwatch.sh"
  version "0.24.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/mennanov/blockwatch/releases/download/v0.24.1/blockwatch-aarch64-apple-darwin.tar.xz"
      sha256 "26be8e96d293ce2d119b600f7a568ca87f0742b2027072a3a5b7a8444ca0f789"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mennanov/blockwatch/releases/download/v0.24.1/blockwatch-x86_64-apple-darwin.tar.xz"
      sha256 "91eb5ace08be36fd80a0b96ece722f753ab2f4abea55323fa3ee9897493b7512"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/mennanov/blockwatch/releases/download/v0.24.1/blockwatch-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d3e6b5aa40d1cb25ad7a010c0bfd66f3dd72d37fec1762f6c0530cadefd47ac3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mennanov/blockwatch/releases/download/v0.24.1/blockwatch-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "81b1c81bb529e88419061d26ea5ff4fec04b3498a23e17e7cbb9f8e404159214"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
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
      bin.install "blockwatch"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "blockwatch"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "blockwatch"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "blockwatch"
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
