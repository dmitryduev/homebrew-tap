class Nebo < Formula
  desc "Terminal sky atlas: the live sky where you are, checked against JPL Horizons"
  homepage "https://github.com/dmitryduev/nebo"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dmitryduev/nebo/releases/download/v0.1.1/nebo-aarch64-apple-darwin.tar.gz"
      sha256 "082a469ac72284d595998041e270027b7ffff3299576fc6a898ca2ce561d7355"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dmitryduev/nebo/releases/download/v0.1.1/nebo-x86_64-apple-darwin.tar.gz"
      sha256 "2f591dfaad2635513a411e6cf64c312a47f785a72ddf4b6c5cc469ff94a0e408"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dmitryduev/nebo/releases/download/v0.1.1/nebo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8bfb6d0b2766f564826cd1a2dfeb836d5259b002f602ee4c54b81396526bb4ca"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dmitryduev/nebo/releases/download/v0.1.1/nebo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9ab4786e1914f09d72a8a4cf0302434c331356a194fe2ca84df0b1aa9253ddf3"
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
