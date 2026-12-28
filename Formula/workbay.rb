class Workbay < Formula
  desc "Scaffold and manage multi-repo workspaces for you and your coding agents"
  homepage "https://github.com/mujudev/workbay#readme"
  version "0.3.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/mujudev/workbay/releases/download/v0.3.1/workbay-aarch64-apple-darwin.tar.xz"
      sha256 "1d75916c7ee87d04de3963d23f82883fb86eeb29a5b5f9ce03e34fdad6e4433e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mujudev/workbay/releases/download/v0.3.1/workbay-x86_64-apple-darwin.tar.xz"
      sha256 "b15a702f735284c3f34f3df255a1f08a0c9ec9787e5e3b729042e21815d49411"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/mujudev/workbay/releases/download/v0.3.1/workbay-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b6a5231f00463e6313afd90352d105fdad050a9f7e122f7411c000430e94cec0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mujudev/workbay/releases/download/v0.3.1/workbay-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "60064821967595f9fcb93c631df3e70a2f0750c881d903adf97753a320859f1b"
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
