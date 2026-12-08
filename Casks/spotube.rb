cask "spotube" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.2.0"
  sha256 arm:   "fa4d430bbcc32f6eadfd2f4ef265fcc6960873cd82798bf380c37206ce2b53f3",
         intel: "c9d8ff6867ea2704a88dcbebce82ccdf3afcd174c2143740f6e0cfc2f68bb41b"

  url "https://github.com/team-spotube/spotube/releases/download/v#{version}/Spotube-macos-#{arch}.dmg"
  name "Spotube"
  desc "Open source, plugin powered music streaming client"
  homepage "https://spotube.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Spotube.app"

  zap trash: [
    "~/Library/Application Support/Spotube",
    "~/Library/Caches/Spotube",
    "~/Library/Preferences/org.spotube.spotube.plist",
    "~/Library/Saved Application State/org.spotube.spotube.savedState",
    "~/Library/WebKit/org.spotube.spotube",
  ]
end
