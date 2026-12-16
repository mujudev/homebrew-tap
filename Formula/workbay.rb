class Workbay < Formula
  desc "Scaffold and manage multi-repo workspaces for you and your coding agents"
  homepage "https://github.com/mujudev/workbay#readme"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/mujudev/workbay/releases/download/v0.1.0/workbay-aarch64-apple-darwin.tar.xz"
      sha256 "44b26efa64de12d216d1230bfb16dcc182e06a057d72f7893405b54600085497"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mujudev/workbay/releases/download/v0.1.0/workbay-x86_64-apple-darwin.tar.xz"
      sha256 "9bda3a3ff5438e2c89626304f708f87f26493c6888f4e39e62f734cae84eb5b9"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/mujudev/workbay/releases/download/v0.1.0/workbay-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ebd953509414837a73fbb1650dadc76293d7efc1d8116c3d274217fcc3c226d1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mujudev/workbay/releases/download/v0.1.0/workbay-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2603adf25a1df14e26167ed61b9f7c8eaae372af93e85748abe1e48acdb07954"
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
