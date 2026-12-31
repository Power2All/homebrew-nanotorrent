cask "nanotorrent" do
  version "0.5.1"
  sha256 "5ea1a5b0eca8fdd3080689050d6fe5217d064c6ecc7704135a7bb304fba185e3"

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
