cask "mymedia" do
  version "3.1.0"
  sha256 "sha256:f60cb16da528572ac1a42cff1872cf036d6ab1e86fd15bfc400a07660421129d"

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
