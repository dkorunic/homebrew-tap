class Minifind < Formula
  desc "Fast, parallel find(1) reimplementation in Rust: a work-stealing directory walker with find-compatible predicates"
  homepage "https://github.com/dkorunic/minifind"
  version "0.11.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dkorunic/minifind/releases/download/0.11.1/minifind-aarch64-apple-darwin.tar.xz"
      sha256 "ce0c42ee00b608b3d51948190db45e23c2342301b93830c87a420f1a3aada617"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dkorunic/minifind/releases/download/0.11.1/minifind-x86_64-apple-darwin.tar.xz"
      sha256 "584e1127e02b04c3d39ec639bf59496352d77d04871a4467c2e6d19143bdb2fe"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dkorunic/minifind/releases/download/0.11.1/minifind-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "06294ce733312abaf5da206e4a3ae31bdba0e29c38b77b7f110ffa47731cb53c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dkorunic/minifind/releases/download/0.11.1/minifind-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "50dc73479efaa294df023a835b69d35e5d71c74c2293ea35d3e7f45b35a9991a"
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
      bin.install "minifind"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "minifind"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "minifind"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "minifind"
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
