class Workbay < Formula
  desc "Scaffold and manage multi-repo workspaces for you and your coding agents"
  homepage "https://github.com/mujudev/workbay#readme"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/mujudev/workbay/releases/download/v0.3.0/workbay-aarch64-apple-darwin.tar.xz"
      sha256 "fa6b6f0986801b5ad91bd260e8214c887c00d91decd048b96783f97631a0561c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mujudev/workbay/releases/download/v0.3.0/workbay-x86_64-apple-darwin.tar.xz"
      sha256 "032fbb131009c2b58f14287fb99dc826659b9cd416a59be23cf9644acd4217dc"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/mujudev/workbay/releases/download/v0.3.0/workbay-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5943ab7a2b19dbd1fcf0178ace8bda92ee616e98ef37909496dbdb9b2e6b2482"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mujudev/workbay/releases/download/v0.3.0/workbay-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "514676d1807794ce9456706267e42166cc3b3a349d3c1fc080e56f48d125a776"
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
