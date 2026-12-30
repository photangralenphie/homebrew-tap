cask "mymedia" do
  version "3.1.1"
  sha256 "97995c97c4bb6e5b428b54e9e49fe0dfb54d5231e613f403389eb4fe34975a76"

  url "https://github.com/photangralenphie/MyMedia/releases/download/v#{version}/MyMedia-v#{version}.dmg"
  name "MyMedia"
  desc "Media library app for browsing and watching movies and TV shows"
  homepage "https://github.com/photangralenphie/MyMedia"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "MyMedia.app"

  zap trash: [
    "~/Library/Application Scripts/com.photagralenphie.MyMedia",
    "~/Library/Application Support/MyMedia",
    "~/Library/Containers/com.photagralenphie.MyMedia",
    "~/Library/Preferences/com.photagralenphie.MyMedia.plist",
  ]
end
