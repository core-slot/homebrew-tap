class Coreslot < Formula
  desc "Memory guard for the heavy commands of parallel coding agents"
  homepage "https://github.com/core-slot/coreslot"
  version "0.16.0"
  license "MIT"

  # The release's prebuilt archives; their sha256 values are those of the release's checksums.txt.
  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/core-slot/coreslot/releases/download/v0.16.0/coreslot_0.16.0_darwin_arm64.tar.gz"
      sha256 "b2cf291eeb9f0d812bb397dd7f9e2a73faa9bd90d11901a168671890082a6af4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/core-slot/coreslot/releases/download/v0.16.0/coreslot_0.16.0_linux_amd64.tar.gz"
      sha256 "6e99c7a99c9417f3bbd1720d545f90af3b8f58bf18c29582c690c314928fb9ee"
    end
    on_arm do
      url "https://github.com/core-slot/coreslot/releases/download/v0.16.0/coreslot_0.16.0_linux_arm64.tar.gz"
      sha256 "f6e186d7cb8daa19fb51cf01aa27b5817bb6c41cbd0152ee19bd6479a9433a89"
    end
  end

  def install
    bin.install "coreslot"
  end

  test do
    assert_match "coreslot #{version}", shell_output("#{bin}/coreslot version")
  end
end
