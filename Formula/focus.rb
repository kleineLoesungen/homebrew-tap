class Focus < Formula
  desc "Was ist heute dran? Aufgaben nach dringend und wichtig, im Terminal."
  homepage "https://github.com/kleineLoesungen/cli-focus"
  version "0.2.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kleineLoesungen/cli-focus/releases/download/v0.2.2/focus-aarch64-apple-darwin.tar.xz"
      sha256 "687c4e8bae88c7622f254db3c31c4d698d76198fbbbc4f752f3d5485f8e1be15"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kleineLoesungen/cli-focus/releases/download/v0.2.2/focus-x86_64-apple-darwin.tar.xz"
      sha256 "ad751220b3c9c0a80c0dd2b7969c944d150753b579defefae2e422d6f96c62a7"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kleineLoesungen/cli-focus/releases/download/v0.2.2/focus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "7de239ad60d94d937d230e4eefe98742e94aa4740b13cb1eba459e2a043c72f4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kleineLoesungen/cli-focus/releases/download/v0.2.2/focus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1d3821a3f66f006a144bcaaf98d9515d989e5891fb8ad83f24e6c4678c91cc43"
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
