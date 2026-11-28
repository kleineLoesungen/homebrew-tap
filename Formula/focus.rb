class Focus < Formula
  desc "Was ist heute dran? Aufgaben nach dringend und wichtig, im Terminal."
  homepage "https://github.com/kleineLoesungen/cli-focus"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kleineLoesungen/cli-focus/releases/download/v0.2.0/focus-aarch64-apple-darwin.tar.xz"
      sha256 "7ae96c6bd587b13d169aacf8953ad198d5a718c72852f43699ec1f7abcaa576b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kleineLoesungen/cli-focus/releases/download/v0.2.0/focus-x86_64-apple-darwin.tar.xz"
      sha256 "9fa5754f70ecb0fd32a44323c321cc1ed405eb42ac3ac94d27ca3d0a34cc9393"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kleineLoesungen/cli-focus/releases/download/v0.2.0/focus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "622a64897f83f477aa1195536ead8c4d0616c1fe6f552f336c6f54418599f664"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kleineLoesungen/cli-focus/releases/download/v0.2.0/focus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a770c864f008aa1ec10f9c5a5ec11f3abe0fbfd20e7d425fefcc2dc522fb218b"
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
