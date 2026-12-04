class Julienne < Formula
  desc "Julia sets, hunted and pressed into wallpapers, with a terminal explorer"
  homepage "https://github.com/dmitryduev/julienne"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dmitryduev/julienne/releases/download/v0.1.0/julienne-aarch64-apple-darwin.tar.gz"
      sha256 "6ce9a8863ce2528f96364a69c75dfde910ba01b705c4f055a44e352513b8d196"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dmitryduev/julienne/releases/download/v0.1.0/julienne-x86_64-apple-darwin.tar.gz"
      sha256 "cd9e4324aabb9e66e80ee38a083c9f47f1705ec4b8760d278a4b53b768fe6d37"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dmitryduev/julienne/releases/download/v0.1.0/julienne-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "85f2ea15ee2993c004b3b692f4b691ef39ea312d02542f6065c5f66d0cab9585"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dmitryduev/julienne/releases/download/v0.1.0/julienne-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a7ee3648ee6a0a8da7e040e2afce745b1b46eb0a4c1873281cd164cf41125ac7"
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
      bin.install "julienne"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "julienne"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "julienne"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "julienne"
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
