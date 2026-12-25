cask "spotube" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.3.0"
  sha256 arm:   "e74716cd9936ef6ca4e5775ed9a0ab80fd32f27634bf608897d7805d250eac14",
         intel: "ade9a09ab3ae59f9b654c511e3188846c15c308dcf4d68b534c42f9bdb5f1bfd"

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
