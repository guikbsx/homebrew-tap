cask "cumulus" do
  version "1.4.0"
  sha256 "0d343548241f6693d778954babcc9acbbd5ebb0311a3743314171fa2840ec969"

  url "https://github.com/guikbsx/xcode-cloud-companion/releases/download/v#{version}/Cumulus-#{version}.zip"
  name "Cumulus"
  desc "Menu bar app for Xcode Cloud builds and usage"
  homepage "https://cumulus.guik.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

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
