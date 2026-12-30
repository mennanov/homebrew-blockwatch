class Blockwatch < Formula
  desc "Cross-file drift checker and codebase hygiene linter that keeps code, configs, and documentation in sync"
  homepage "https://blockwatch.sh"
  version "0.24.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/mennanov/blockwatch/releases/download/v0.24.0/blockwatch-aarch64-apple-darwin.tar.xz"
      sha256 "e8dc6dd30974ce8078fd6d22db82768aa794c30bfc6f017de62256c329184e9c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mennanov/blockwatch/releases/download/v0.24.0/blockwatch-x86_64-apple-darwin.tar.xz"
      sha256 "9fbf9159cdbe5e84b26664fdc13630cb3e00b954077d81ded812381c415cf2d1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/mennanov/blockwatch/releases/download/v0.24.0/blockwatch-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "057ccc3c15a146875438794216b42c78ea5951940a8f25b2d07e204464f91bd2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mennanov/blockwatch/releases/download/v0.24.0/blockwatch-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "818cb6fa8e27d17e0df20cd62fe00fddeb1bdb46e0a8ba25cf61ea481c88c698"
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
