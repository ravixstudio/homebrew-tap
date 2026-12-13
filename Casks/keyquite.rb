cask "keyquite" do
  version "0.1.0"
  sha256 "b0422c8fecd85be5186a8f5a994a5361455360425ebcb9687a4a3ede2031b525"

  url "https://keyquite.ravixstudio.com/KeyQuite-#{version}.dmg"
  name "KeyQuite"
  desc "Menu bar app that mutes your microphone while you type"
  homepage "https://keyquite.ravixstudio.com/"

  livecheck do
    url "https://keyquite.ravixstudio.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "KeyQuite.app"

  zap trash: [
    "~/Library/Application Support/KeyQuite",
    "~/Library/Caches/com.ravixstudio.keyquite",
    "~/Library/HTTPStorages/com.ravixstudio.keyquite",
    "~/Library/Preferences/com.ravixstudio.keyquite.plist",
  ]
end
