class Coreslot < Formula
  desc "Memory guard for the heavy commands of parallel coding agents"
  homepage "https://github.com/core-slot/coreslot"
  version "0.15.0"
  license "MIT"

  # The release's prebuilt archives; their sha256 values are those of the release's checksums.txt.
  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/core-slot/coreslot/releases/download/v0.15.0/coreslot_0.15.0_darwin_arm64.tar.gz"
      sha256 "1f86ecf1f97005135bcf3fe36a0b98753d363d72dc0a8788320f99cc0054ca17"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/core-slot/coreslot/releases/download/v0.15.0/coreslot_0.15.0_linux_amd64.tar.gz"
      sha256 "d41fd2bd9ec591a36361e94d765f19cd281cc3e697db72ac167c7cc6e4b46415"
    end
    on_arm do
      url "https://github.com/core-slot/coreslot/releases/download/v0.15.0/coreslot_0.15.0_linux_arm64.tar.gz"
      sha256 "e4945ef1a4290a330fa4f8524ee887f4d8ed8142d8b4457a27da7981d41768a3"
    end
  end

  def install
    bin.install "coreslot"
  end

  test do
    assert_match "coreslot #{version}", shell_output("#{bin}/coreslot version")
  end
end
