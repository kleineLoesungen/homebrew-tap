class Focus < Formula
  desc "Was ist heute dran? Aufgaben nach dringend und wichtig, im Terminal."
  homepage "https://github.com/kleineLoesungen/cli-focus"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kleineLoesungen/cli-focus/releases/download/v0.3.0/focus-aarch64-apple-darwin.tar.xz"
      sha256 "7d06892a94e46f183b3ef2d8928e2ede0cab43dc36a0a41fc935c96785d4117e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kleineLoesungen/cli-focus/releases/download/v0.3.0/focus-x86_64-apple-darwin.tar.xz"
      sha256 "cf035d7e2dd891e257f099eb3d5f7072c3952fe5dbfda3112e7c81b7ed24dd0d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kleineLoesungen/cli-focus/releases/download/v0.3.0/focus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "fc11a2f54d12172667e028c0998d926dfea35d536324472e20dc8169a555c7dd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kleineLoesungen/cli-focus/releases/download/v0.3.0/focus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3fc009c6ead3f66e0fb8ddda715b6a48f7115dd204ae068f6422a9f76c71210b"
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
