class Coreslot < Formula
  desc "Memory guard for the heavy commands of parallel coding agents"
  homepage "https://github.com/core-slot/coreslot"
  version "0.16.1"
  license "MIT"

  # The release's prebuilt archives; their sha256 values are those of the release's checksums.txt.
  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/core-slot/coreslot/releases/download/v0.16.1/coreslot_0.16.1_darwin_arm64.tar.gz"
      sha256 "28c53cfdfd4ccb873bfee64d875879c9b8e506c99777a9ef3b02f4340ed4c95a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/core-slot/coreslot/releases/download/v0.16.1/coreslot_0.16.1_linux_amd64.tar.gz"
      sha256 "3fa9cf1327a41dc533209efefdec754ac579b4b410c20559ab60a5320e0eb29b"
    end
    on_arm do
      url "https://github.com/core-slot/coreslot/releases/download/v0.16.1/coreslot_0.16.1_linux_arm64.tar.gz"
      sha256 "2298fdbf0c5102644c2410c58797a3d9007cb97365cce69a5a5a6bb31de3d6de"
    end
  end

  def install
    bin.install "coreslot"
  end

  test do
    assert_match "coreslot #{version}", shell_output("#{bin}/coreslot version")
  end
end
