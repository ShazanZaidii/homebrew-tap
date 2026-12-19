cask "airbridge" do
  version "3.6.1"
  sha256 "a62f33159a6bb7162e15a7b047c7fb932a9f74209f57dcbbda3a727fe349f96f"

  url "https://github.com/ShazanZaidii/AirBridge/releases/download/v#{version}/AirBridge-macOS.dmg"
  name "AirBridge"
  desc "Clipboard, files, mouse, keyboard, calls and notifications across your devices"
  homepage "https://shazanzaidi.com/airbridge/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "AirBridge.app"

  zap trash: [
    "~/Library/Caches/com.shazan.AirBridge",
    "~/Library/Containers/com.shazan.AirBridge.AirBridgeShare",
    "~/Library/Containers/com.shazan.AirBridge.AirBridgeWidgets",
    "~/Library/Group Containers/group.com.shazan.AirBridge",
    "~/Library/HTTPStorages/com.shazan.AirBridge",
    "~/Library/Logs/AirBridge",
    "~/Library/Preferences/com.shazan.AirBridge.plist",
  ]

  caveats <<~EOS
    If macOS says AirBridge can't be opened the first time:
      System Settings › Privacy & Security › Open Anyway
  EOS
end
