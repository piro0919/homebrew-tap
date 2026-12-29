cask "mixeen" do
  version "0.2.0"
  sha256 "64d47040c6741db731bb52e45baf76ef59b8cef3d70ad21cd7c061d8b1a2f0c5"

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
