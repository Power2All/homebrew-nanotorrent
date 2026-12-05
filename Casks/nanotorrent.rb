cask "nanotorrent" do
  version "0.4.8"
  sha256 "614e96c092ba2dcffcf9064d4e8a7427ff58b536c71e1cd2911464d2d0870a0a"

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
