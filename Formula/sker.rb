class Sker < Formula
  desc "Sker CLI: offline-first architectural rule engine and agent gate"
  homepage "https://github.com/ai-timer/sker"
  version "0.2.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ai-timer/sker/releases/download/v0.2.1/sker-aarch64-apple-darwin.tar.xz"
      sha256 "e0b4044bd54918ce254ebfe6e518dbeebeabbd9353b40d85ba3e24d175843547"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ai-timer/sker/releases/download/v0.2.1/sker-x86_64-apple-darwin.tar.xz"
      sha256 "1a266a95e20b353477d30b9581e1e01d50c9db47fc8b9e4ecdb528150d4d0454"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ai-timer/sker/releases/download/v0.2.1/sker-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "384a07389f5f031baa878c08c22be1bc50ad4a415c1437b6704ff93f62bceebd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ai-timer/sker/releases/download/v0.2.1/sker-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d5230e0be72fdfd1c5e8989337fed0217214cedef2301f74cd919b6c13aa70bd"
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
