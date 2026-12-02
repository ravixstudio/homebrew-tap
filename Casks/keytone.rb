cask "keytone" do
  version "0.3.0"
  sha256 "a6d8727c5f18fb2c917d0f3015267c18ea0b9fcbbd1fa069d0a6551e9e77c514"

  url "https://keytone.ravixstudio.com/KeyTone-#{version}.dmg"
  name "KeyTone"
  desc "Menu bar app that plays mechanical keyboard sounds as you type"
  homepage "https://keytone.ravixstudio.com/"

  livecheck do
    url "https://keytone.ravixstudio.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "KeyTone.app"

  zap trash: [
    "~/Library/Application Support/KeyTone",
    "~/Library/Caches/com.ravixstudio.keytone",
    "~/Library/HTTPStorages/com.ravixstudio.keytone",
    "~/Library/Preferences/com.ravixstudio.keytone.plist",
  ]
end
