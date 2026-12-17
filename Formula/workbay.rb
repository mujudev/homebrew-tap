class Workbay < Formula
  desc "Scaffold and manage multi-repo workspaces for you and your coding agents"
  homepage "https://github.com/mujudev/workbay#readme"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/mujudev/workbay/releases/download/v0.2.0/workbay-aarch64-apple-darwin.tar.xz"
      sha256 "82edee1988650f1e71cea02825f765f238a89050856a11a9419bef9f4eb20827"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mujudev/workbay/releases/download/v0.2.0/workbay-x86_64-apple-darwin.tar.xz"
      sha256 "afda4e07045cc52cffd15264153106727d6b82cccbe5cfd94885bf0fa86fd835"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/mujudev/workbay/releases/download/v0.2.0/workbay-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "000b13a100cd5f1d1e03d954ea8ca7a31de24fc52fad6520ff653f0804604af9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mujudev/workbay/releases/download/v0.2.0/workbay-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ac907904fdd2a55a597f5cbddb8f597e04d4fca0c7e8c8eead763fda3ff2b3eb"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":              {},
    "aarch64-unknown-linux-gnu":         {},
    "x86_64-apple-darwin":               {},
    "x86_64-unknown-linux-gnu":          {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static":  {},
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
      bin.install "wb"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "wb"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "wb"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "wb"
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
