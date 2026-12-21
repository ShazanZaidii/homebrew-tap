cask "airbridge" do
  version "3.6.2"
  sha256 "e741e5bef4c6a3fdde805d9923e48fb6760ab8fda9c545ebc4d36ce47ef6615c"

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
