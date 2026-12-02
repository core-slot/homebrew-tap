cask "coreslot-menubar" do
  version "0.2.2"
  sha256 "afe7f937e107768b93516a16734431ee3f7784a7b1181d1097d5b5bdb8e8819f"

  url "https://github.com/core-slot/coreslot-menubar/releases/download/v#{version}/coreslot-menubar-#{version}.zip"
  name "coreslot"
  desc "Menu bar view of what coreslot runs, queues and holds in memory"
  homepage "https://github.com/core-slot/coreslot-menubar"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "coreslot.app"

  uninstall quit: "io.github.core-slot.menubar"

  zap trash: [
    "~/Library/Preferences/io.github.core-slot.menubar.plist",
    "~/Library/Saved Application State/io.github.core-slot.menubar.savedState",
  ]
end
