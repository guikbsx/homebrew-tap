cask "cumulus" do
  version "1.3.1"
  sha256 "eaca5b8efc1c4230fecc53327611e644a7b28b4fb7d081cd21c696aaf2f2d7fe"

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
