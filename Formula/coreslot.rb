class Coreslot < Formula
  desc "Memory guard for the heavy commands of parallel coding agents"
  homepage "https://github.com/core-slot/coreslot"
  version "0.15.1"
  license "MIT"

  # The release's prebuilt archives; their sha256 values are those of the release's checksums.txt.
  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/core-slot/coreslot/releases/download/v0.15.1/coreslot_0.15.1_darwin_arm64.tar.gz"
      sha256 "51498c8e15a4a0a7ef0c37cb9ad454eeea104aa0d2d095d5b6dfe71ae5e1b450"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/core-slot/coreslot/releases/download/v0.15.1/coreslot_0.15.1_linux_amd64.tar.gz"
      sha256 "468e6ab4367705f34c81a3a53c24ea8760c823734f00c1fd2e0a9009f59f9e80"
    end
    on_arm do
      url "https://github.com/core-slot/coreslot/releases/download/v0.15.1/coreslot_0.15.1_linux_arm64.tar.gz"
      sha256 "b64a3c337e6fde649a2b19c4bc27e51868604db08510b369e5db9f7e0409d70c"
    end
  end

  def install
    bin.install "coreslot"
  end

  test do
    assert_match "coreslot #{version}", shell_output("#{bin}/coreslot version")
  end
end
