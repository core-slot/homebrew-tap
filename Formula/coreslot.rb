class Coreslot < Formula
  desc "Memory guard for the heavy commands of parallel coding agents"
  homepage "https://github.com/core-slot/coreslot"
  version "0.18.2"
  license "MIT"

  # The release's prebuilt archives; their sha256 values are those of the release's checksums.txt.
  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/core-slot/coreslot/releases/download/v0.18.2/coreslot_0.18.2_darwin_arm64.tar.gz"
      sha256 "44fefbc428e582ffc1974ae2076d67bc56dee89abaca003027e2511b80a5aed8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/core-slot/coreslot/releases/download/v0.18.2/coreslot_0.18.2_linux_amd64.tar.gz"
      sha256 "388d7d16d47edec5ba8c1c71acac41eb58947928c89b533142ce6f4052ab5e41"
    end
    on_arm do
      url "https://github.com/core-slot/coreslot/releases/download/v0.18.2/coreslot_0.18.2_linux_arm64.tar.gz"
      sha256 "42ef2a1e22b48ed7e239bdc2fa355be3e4a54bb29fb3a8fd2b7ea4406c1745ff"
    end
  end

  def install
    bin.install "coreslot"
  end

  test do
    assert_match "coreslot #{version}", shell_output("#{bin}/coreslot version")
  end
end
