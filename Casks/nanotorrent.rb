cask "nanotorrent" do
  version "0.4.9"
  sha256 "d292e6623178d5c4a0b2c8846c9736b014ec134f35916c8a5178ad698dc890ff"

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
