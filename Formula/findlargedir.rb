class Findlargedir < Formula
  desc "Fast Rust CLI to find "black hole" directories with millions of entries, without reading them"
  homepage "https://github.com/dkorunic/findlargedir"
  version "0.15.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dkorunic/findlargedir/releases/download/0.15.0/findlargedir-aarch64-apple-darwin.tar.xz"
      sha256 "5be9c6d56495f7376457d8c240c3e4290eb9b971126fd9af80d3fc11021a153c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dkorunic/findlargedir/releases/download/0.15.0/findlargedir-x86_64-apple-darwin.tar.xz"
      sha256 "80a43efe92c544c7105f6b07d717a9c04f55f807a7ca509ea07e501a3e37de65"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dkorunic/findlargedir/releases/download/0.15.0/findlargedir-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9d99454eda690d9ff78c4b07b5aee82c8f0dbeb0d3e8b5636cc2fdb8aa93834a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dkorunic/findlargedir/releases/download/0.15.0/findlargedir-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "54e98a6e231ed1d6f8fd83b327fb79cb9b8773c675f1b80cf923b5082a2fd438"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-unknown-linux-gnu": {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static": {}
  }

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
      bin.install "findlargedir"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "findlargedir"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "findlargedir"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "findlargedir"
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
