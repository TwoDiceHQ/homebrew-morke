cask "morke" do
  version "27.2.1,10"
  sha256 "93203119c867aa77936a676dab046d69a7711ef67e8a99523ea949eb7878fdd2"

  url "https://morke.co/releases/mac/Morke-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Morke"
  desc "Menu bar VPN client"
  homepage "https://morke.co/"

  livecheck do
    url "https://morke.co/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Morke.app"

  uninstall quit: "tech.twodice.morke"

  zap trash: [
    "/private/var/root/Library/Containers/tech.twodice.morke.tunnel",
    "/private/var/root/Library/Group Containers/group.tech.twodice.morke",
    "~/Library/Application Support/tech.twodice.morke",
    "~/Library/Caches/tech.twodice.morke",
    "~/Library/Group Containers/group.tech.twodice.morke",
    "~/Library/HTTPStorages/tech.twodice.morke",
    "~/Library/HTTPStorages/tech.twodice.morke.binarycookies",
    "~/Library/Preferences/tech.twodice.morke.plist",
    "~/Library/Saved Application State/tech.twodice.morke.savedState",
  ]
end
