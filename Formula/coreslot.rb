class Coreslot < Formula
  desc "Memory guard for the heavy commands of parallel coding agents"
  homepage "https://github.com/core-slot/coreslot"
  version "0.19.0"
  license "MIT"

  # The release's prebuilt archives; their sha256 values are those of the release's checksums.txt.
  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/core-slot/coreslot/releases/download/v0.19.0/coreslot_0.19.0_darwin_arm64.tar.gz"
      sha256 "86e5240096f2d3f9b95e2f88de4b3902e6928bb796a8313f57a890a1284c7539"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/core-slot/coreslot/releases/download/v0.19.0/coreslot_0.19.0_linux_amd64.tar.gz"
      sha256 "3a06327e308e24e61ea5226b72d553ce89c78d4e70c3ecd2ace6e2d11edaf5f2"
    end
    on_arm do
      url "https://github.com/core-slot/coreslot/releases/download/v0.19.0/coreslot_0.19.0_linux_arm64.tar.gz"
      sha256 "83fcdef233049c689834cb4eee8da250c0addd73822a0bed238914eb2b82c6c4"
    end
  end

  def install
    bin.install "coreslot"
  end

  test do
    assert_match "coreslot #{version}", shell_output("#{bin}/coreslot version")
  end
end
