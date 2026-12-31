cask "rustyamp" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.0"
  sha256 arm:   "6e240fcbf1078993fe384fb9fea2773396a00fb3bab0524dabd85a4cb9fc0298",
         intel: "0f5f9878a14602fd6c7b8be990f037054b0b5538e3804b6e8a4050e3682e208a"

  url "https://github.com/Sepiidae/rustyamp/releases/download/v#{version}/rustyamp-macos-#{arch}.dmg"
  name "RustyAmp"
  desc "Classic-style media player with visualizations, skins, live TV and an MCP server"
  homepage "https://github.com/Sepiidae/rustyamp"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "RustyAmp.app"
  binary "#{appdir}/RustyAmp.app/Contents/MacOS/rustyamp"

  # The app is ad-hoc signed, not notarized: clear the download quarantine so it opens.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/RustyAmp.app"]
  end

  zap trash: "~/Library/Application Support/RustyAmp"

  caveats <<~EOS
    RustyAmp plays most formats on its own. For video, live TV and uncommon audio formats:
      brew install ffmpeg
  EOS
end
