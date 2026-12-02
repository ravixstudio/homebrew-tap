cask "keytone" do
  version "0.2.3"
  sha256 "83c07cc719f1c1ee0274701beca706bf87f8f6b564d932c1fbba298493bbb1d7"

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
