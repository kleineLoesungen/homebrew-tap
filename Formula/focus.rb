class Focus < Formula
  desc "Was ist heute dran? Aufgaben nach dringend und wichtig, im Terminal."
  homepage "https://kleineloesungen.github.io/cli-focus/"
  version "0.3.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kleineLoesungen/cli-focus/releases/download/v0.3.4/focus-aarch64-apple-darwin.tar.xz"
      sha256 "9b67a4e92d44d0836aa5e8da25992609c1062a772a6dc278bc91d5a42ec7a275"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kleineLoesungen/cli-focus/releases/download/v0.3.4/focus-x86_64-apple-darwin.tar.xz"
      sha256 "ed437b18e1c00b6ffdf91b0c83f4181363ea921d3275ea58380c2b987378b912"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kleineLoesungen/cli-focus/releases/download/v0.3.4/focus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "bf4e7e9c4b9d242b1f9469eb7887a61687218e8e8bac78a05587451edb429e2c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kleineLoesungen/cli-focus/releases/download/v0.3.4/focus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e70fd4428bb7ad2992c3b2bcf5b7063f9ea238b0f411d7516a142951ea249fec"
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
