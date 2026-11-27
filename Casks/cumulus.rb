cask "cumulus" do
  version "1.2.1"
  sha256 "5cb5ae16728dcf59f7433045fe599d14e84bc14bf2c3d83bc68fe577d69f298d"

  url "https://github.com/guikbsx/xcode-cloud-companion/releases/download/v#{version}/Cumulus-#{version}.zip"
  name "Cumulus"
  desc "Menu bar app for Xcode Cloud builds and usage"
  homepage "https://cumulus.guik.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "Cumulus.app"
  binary "#{appdir}/Cumulus.app/Contents/Helpers/cumulus"

  zap trash: [
    "~/Library/Application Scripts/4HYT2U85R2.com.guik.cumulus",
    "~/Library/Application Scripts/com.guik.xcode-cloud-companion",
    "~/Library/Application Scripts/com.guik.xcode-cloud-companion.cli",
    "~/Library/Application Scripts/com.guik.xcode-cloud-companion.widgets",
    "~/Library/Containers/com.guik.xcode-cloud-companion",
    "~/Library/Containers/com.guik.xcode-cloud-companion.cli",
    "~/Library/Containers/com.guik.xcode-cloud-companion.widgets",
    "~/Library/Group Containers/4HYT2U85R2.com.guik.cumulus",
  ]
end
