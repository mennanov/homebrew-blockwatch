class Blockwatch < Formula
  desc "Cross-file drift checker and codebase hygiene linter that keeps code, configs, and documentation in sync"
  homepage "https://blockwatch.sh"
  version "0.24.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/mennanov/blockwatch/releases/download/v0.24.3/blockwatch-aarch64-apple-darwin.tar.xz"
      sha256 "ae42d9105a7eac17f47efae32933844b221d75ae01b2f074826b61c623bf83d2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mennanov/blockwatch/releases/download/v0.24.3/blockwatch-x86_64-apple-darwin.tar.xz"
      sha256 "a727de2b173b0e005cab1b94aca2088fa6330e22944724599de8ff4071025894"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/mennanov/blockwatch/releases/download/v0.24.3/blockwatch-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "389e323afd080ee09b61fc1fb13fa1d7025be3d18fbb47ffa3ac307784b2d3d2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mennanov/blockwatch/releases/download/v0.24.3/blockwatch-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "53c0639e46c761b0c2d1cf33c9bf0630e86fb094238a3a64fdf7f5741a12de80"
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
