class Waffle < Formula
  desc "Steerable adaptive-optics loop in the terminal, at the scale of Robo-AO"
  homepage "https://github.com/dmitryduev/waffle"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dmitryduev/waffle/releases/download/v0.1.0/waffle-aarch64-apple-darwin.tar.gz"
      sha256 "3ac5db1f924a13eab243b8474eb02919e29b653b7633cc715632321f98571334"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dmitryduev/waffle/releases/download/v0.1.0/waffle-x86_64-apple-darwin.tar.gz"
      sha256 "b7cd4be7ee821a05a41770cc31e25a95c6736d492ee74f5bb47a023b7d945f91"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dmitryduev/waffle/releases/download/v0.1.0/waffle-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9d1f3c7f227b531b7106b197a12789c66262e9d77f9de384a60ee86da70a220d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dmitryduev/waffle/releases/download/v0.1.0/waffle-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3d395a1bc340403f789dec5bc0bb8377e48e5d36520d8f79c2ef8dc8aab87e74"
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
      bin.install "waffle"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "waffle"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "waffle"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "waffle"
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
