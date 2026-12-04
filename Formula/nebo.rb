class Nebo < Formula
  desc "Terminal sky atlas: the live sky where you are, checked against JPL Horizons"
  homepage "https://github.com/dmitryduev/nebo"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dmitryduev/nebo/releases/download/v0.1.0/nebo-aarch64-apple-darwin.tar.gz"
      sha256 "c660dda21fe6a226bb3e73b57007fc8d269d26029aa37772b95280e9bec4b58f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dmitryduev/nebo/releases/download/v0.1.0/nebo-x86_64-apple-darwin.tar.gz"
      sha256 "648ce72e3ed8e0a0c86713fe8757480d9fc0a7f0cf9398897e5523557a16c655"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dmitryduev/nebo/releases/download/v0.1.0/nebo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3c762e074a37e1e42544c9973536cf093a746d6d81ec30ef5b74cb5c2c5272f1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dmitryduev/nebo/releases/download/v0.1.0/nebo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ed5dcb09e78fbbf2ec6fea4fbaf7360980fee26f652e6032df30b8b30b9eae89"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static": {},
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
      bin.install "nebo"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "nebo"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "nebo"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "nebo"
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
