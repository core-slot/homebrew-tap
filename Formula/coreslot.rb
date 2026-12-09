class Coreslot < Formula
  desc "Memory guard for the heavy commands of parallel coding agents"
  homepage "https://github.com/core-slot/coreslot"
  version "0.18.0"
  license "MIT"

  # The release's prebuilt archives; their sha256 values are those of the release's checksums.txt.
  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/core-slot/coreslot/releases/download/v0.18.0/coreslot_0.18.0_darwin_arm64.tar.gz"
      sha256 "f9338ea5553f7a87e8d82569267153448bf0e38542b8e17a8d5a181f2a8e0003"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/core-slot/coreslot/releases/download/v0.18.0/coreslot_0.18.0_linux_amd64.tar.gz"
      sha256 "a1e9bfde23347d68db3236aef74094c90bfa6f8f4fc2c4ed8867c173e3f25ebb"
    end
    on_arm do
      url "https://github.com/core-slot/coreslot/releases/download/v0.18.0/coreslot_0.18.0_linux_arm64.tar.gz"
      sha256 "0ab5777dda886301505a063f7ff052d2cd56e6f10c1e7b659e92e3f7ed1b9c06"
    end
  end

  def install
    bin.install "coreslot"
  end

  test do
    assert_match "coreslot #{version}", shell_output("#{bin}/coreslot version")
  end
end
