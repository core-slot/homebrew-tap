class Coreslot < Formula
  desc "Memory guard for the heavy commands of parallel coding agents"
  homepage "https://github.com/core-slot/coreslot"
  version "0.17.1"
  license "MIT"

  # The release's prebuilt archives; their sha256 values are those of the release's checksums.txt.
  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/core-slot/coreslot/releases/download/v0.17.1/coreslot_0.17.1_darwin_arm64.tar.gz"
      sha256 "40d25b28c059d832543bdbf19576415c1afb54a43b3fbf209273c145bf6963b4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/core-slot/coreslot/releases/download/v0.17.1/coreslot_0.17.1_linux_amd64.tar.gz"
      sha256 "488419acc9187e57760fe24e48ce12dd0416071f01ee0aff0c8c2b12d3cb123b"
    end
    on_arm do
      url "https://github.com/core-slot/coreslot/releases/download/v0.17.1/coreslot_0.17.1_linux_arm64.tar.gz"
      sha256 "49836adbee11d23f475a877abd8483491b379d1526db4dca107d068cebd71183"
    end
  end

  def install
    bin.install "coreslot"
  end

  test do
    assert_match "coreslot #{version}", shell_output("#{bin}/coreslot version")
  end
end
