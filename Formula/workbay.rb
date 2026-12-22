class Workbay < Formula
  desc "Scaffold and manage multi-repo workspaces for you and your coding agents"
  homepage "https://github.com/mujudev/workbay#readme"
  version "0.2.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/mujudev/workbay/releases/download/v0.2.1/workbay-aarch64-apple-darwin.tar.xz"
      sha256 "98da7c95d4ce0e39d2ef59d8732cb827032ed650ffb884375cb9d9f1cb75ae5b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mujudev/workbay/releases/download/v0.2.1/workbay-x86_64-apple-darwin.tar.xz"
      sha256 "d05478207fff2f86a20e272b981a46287458f8ab5b3c2d5cafc78ef70301fc95"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/mujudev/workbay/releases/download/v0.2.1/workbay-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2781d8ab041de6c2e188904bbc716514fd8b36984749501661e0273ca4ab04bc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mujudev/workbay/releases/download/v0.2.1/workbay-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7bba7f989c21e515129d7cf1b445d2ea6bef3dc38ea3969e239d1dcc9b51f6a7"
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
