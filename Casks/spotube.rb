cask "spotube" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.1.0"
  sha256 arm:   "35b76ac272845cbcbbde7a5e4416b1c209d3eeed5479289d765a7a3b406ddba7",
         intel: "da6cdb0312c7f39b9535248d8387eb7477f8c595b825f791ab8cb8c1bf84b98c"

  url "https://github.com/team-spotube/spotube/releases/download/v#{version}/Spotube-macos-#{arch}.dmg",
      verified: "github.com/team-spotube/spotube/"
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
