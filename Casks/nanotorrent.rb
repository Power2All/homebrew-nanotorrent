cask "nanotorrent" do
  version "0.5.0"
  sha256 "5df3409235a3d462b6359d00a70b4bc6076e13546a73ac432e3372e9c7e0352d"

  url "https://github.com/Power2All/nanotorrent/releases/download/v#{version}/nanotorrent-#{version}.dmg"
  name "NanoTorrent"
  desc "Tiny, hackable BitTorrent client"
  homepage "https://www.nanotorrent.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  app "NanoTorrent.app"
  binary "#{appdir}/NanoTorrent.app/Contents/MacOS/nanotorrent"

  zap trash: [
    "~/Library/Application Support/NanoTorrent",
    "~/Library/LaunchAgents/org.nanotorrent.NanoTorrent.plist",
  ]

  caveats <<~EOS
    NanoTorrent is not signed or notarised by Apple, so macOS blocks the first
    launch. Either open it once with right-click > Open, or clear the
    quarantine flag:

      xattr -dr com.apple.quarantine "#{appdir}/NanoTorrent.app"
  EOS
end
