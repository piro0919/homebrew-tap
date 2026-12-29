cask "mixeen" do
  version "0.1.0"
  sha256 "f947941660f97c39f30fb482b5f7405111544a1de14b53e9e9d574a2ccc81027"

  url "https://github.com/piro0919/mixeen/releases/download/v#{version}/Mixeen-#{version}.dmg"
  name "Mixeen"
  desc "Menu bar app that sets the volume of each app separately"
  homepage "https://github.com/piro0919/mixeen"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Mixeen.app"

  uninstall quit: "io.kkweb.mixeen"

  zap trash: [
    "~/Library/Application Support/io.kkweb.mixeen",
    "~/Library/Caches/io.kkweb.mixeen",
    "~/Library/Preferences/io.kkweb.mixeen.plist",
    "~/Library/Saved Application State/io.kkweb.mixeen.savedState",
  ]
end
