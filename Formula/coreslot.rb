class Coreslot < Formula
  desc "Memory guard for the heavy commands of parallel coding agents"
  homepage "https://github.com/core-slot/coreslot"
  version "0.17.0"
  license "MIT"

  # The release's prebuilt archives; their sha256 values are those of the release's checksums.txt.
  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/core-slot/coreslot/releases/download/v0.17.0/coreslot_0.17.0_darwin_arm64.tar.gz"
      sha256 "e90865aa7c540fb27efa5d541e9fc26f1a9154b8e2297065f27c052234d33a0f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/core-slot/coreslot/releases/download/v0.17.0/coreslot_0.17.0_linux_amd64.tar.gz"
      sha256 "9c348a570411d934c8e7aa2f2c83a5428da2da56abb3ef456c188e242642697c"
    end
    on_arm do
      url "https://github.com/core-slot/coreslot/releases/download/v0.17.0/coreslot_0.17.0_linux_arm64.tar.gz"
      sha256 "f7b3207acc0620999fec0f96be1014817f5612ab110056ec110c96a4938bdf0d"
    end
  end

  def install
    bin.install "coreslot"
  end

  test do
    assert_match "coreslot #{version}", shell_output("#{bin}/coreslot version")
  end
end
