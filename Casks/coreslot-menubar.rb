cask "coreslot-menubar" do
  version "0.2.1"
  sha256 "42f0c1b05326ea1ba5026e9c9fdc0c0b87b528fe6e7e14637627c20b8a158013"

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
