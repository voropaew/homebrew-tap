class Vastop < Formula
  desc "Btop-inspired, read-only Vast.ai terminal dashboard"
  homepage "https://github.com/zabojeb/vastop"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zabojeb/vastop/releases/download/v0.1.0/vastop_v0.1.0_darwin_arm64.tar.gz"
      sha256 "27b1c026d0ffd10bdfdd0f6ddaf6eaaa1483db3ee024da25a1d11fab2d8f9839"
    else
      url "https://github.com/zabojeb/vastop/releases/download/v0.1.0/vastop_v0.1.0_darwin_amd64.tar.gz"
      sha256 "fdfcd8db9e1fffce9d563eb7a1847ffd6b67e3bd7e05776b9ed059a6553f1bb0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zabojeb/vastop/releases/download/v0.1.0/vastop_v0.1.0_linux_arm64.tar.gz"
      sha256 "66b9477a83a08dd647e38df1b7437b3f8ea811c4eee240378b0e01da16a2a6f2"
    else
      url "https://github.com/zabojeb/vastop/releases/download/v0.1.0/vastop_v0.1.0_linux_amd64.tar.gz"
      sha256 "816b35485f6fece7747208dea4cf26c75e970362259f7c89710b894b1dc74719"
    end
  end

  def install
    bin.install "vastop"
    doc.install "README.md", "CHANGELOG.md"
  end

  def caveats
    <<~EOS
      Install and authenticate the Vast.ai CLI before using live mode:
        vastai show user --raw
      Try the dashboard without credentials:
        vastop --demo
    EOS
  end

  test do
    assert_match "vastop v#{version}", shell_output("#{bin}/vastop --version")
    assert_match "42.85", shell_output("#{bin}/vastop --demo --once")
  end
end
