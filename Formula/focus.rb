class Focus < Formula
  desc "Was ist heute dran? Aufgaben nach dringend und wichtig, im Terminal."
  homepage "https://github.com/kleineLoesungen/cli-focus"
  version "0.3.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kleineLoesungen/cli-focus/releases/download/v0.3.2/focus-aarch64-apple-darwin.tar.xz"
      sha256 "f8a9f835eb2ff28eda3159704683240faea62ec716a0fa5a95d3272aaba94089"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kleineLoesungen/cli-focus/releases/download/v0.3.2/focus-x86_64-apple-darwin.tar.xz"
      sha256 "cefd20f89ac4f90ae7b79ed94314131a5d3ea1296d64adb0166429c17437414c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kleineLoesungen/cli-focus/releases/download/v0.3.2/focus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ea06666c44a2dd8ea5527e92b624ceb8432adfe72fd37e1e54da9cca3e812f07"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kleineLoesungen/cli-focus/releases/download/v0.3.2/focus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5e31a29ea51c1e352aea049a2ff4a91d680aa5907d9f581ee52610ac0cd2718b"
    end
  end
  license "GPL-3.0-or-later"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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
      bin.install "focus"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "focus"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "focus"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "focus"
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
