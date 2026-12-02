class Sker < Formula
  desc "Sker CLI: offline-first architectural rule engine and agent gate"
  homepage "https://github.com/ai-timer/sker"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ai-timer/sker/releases/download/v0.2.0/sker-aarch64-apple-darwin.tar.xz"
      sha256 "60660ea086eb148c63bd7929896d503a8ce1c94fd206debeef7821e68820b0be"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ai-timer/sker/releases/download/v0.2.0/sker-x86_64-apple-darwin.tar.xz"
      sha256 "acd8120b1b49d3d4793dc46f4ca200d9e00bc6365dd6b42fe46b00aa91420c0b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ai-timer/sker/releases/download/v0.2.0/sker-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c4e2a96702dffdb7dfce9198c310a19915e14529a115193f11029e5c6b909a98"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ai-timer/sker/releases/download/v0.2.0/sker-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "17ae74da1ac2441abe365eff427d476941e5ed383e84c7b0a6d75dd32d47fde3"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "sker"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "sker"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "sker"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "sker"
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
