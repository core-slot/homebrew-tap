class Coreslot < Formula
  desc "Memory guard for the heavy commands of parallel coding agents"
  homepage "https://github.com/core-slot/coreslot"
  version "0.18.1"
  license "MIT"

  # The release's prebuilt archives; their sha256 values are those of the release's checksums.txt.
  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/core-slot/coreslot/releases/download/v0.18.1/coreslot_0.18.1_darwin_arm64.tar.gz"
      sha256 "64521f3f22f2fe4160b87efdb291a1535dcd83fb822da672cab1829b65203698"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/core-slot/coreslot/releases/download/v0.18.1/coreslot_0.18.1_linux_amd64.tar.gz"
      sha256 "b1e89bdfa78392473e07137a474f6c654fc9e5887fda527718a7b86dcba10e43"
    end
    on_arm do
      url "https://github.com/core-slot/coreslot/releases/download/v0.18.1/coreslot_0.18.1_linux_arm64.tar.gz"
      sha256 "20b9934cabc76452fe60430df403e76dc7d3028db9befcdb5d459a09eeefe680"
    end
  end

  def install
    bin.install "coreslot"
  end

  test do
    assert_match "coreslot #{version}", shell_output("#{bin}/coreslot version")
  end
end
