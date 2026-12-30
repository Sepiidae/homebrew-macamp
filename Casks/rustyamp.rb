cask "rustyamp" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.0"
  sha256 arm:   "7a59f8981d33fef08e0266f31eb0e03f31d80ebca315ee671ee781837c5ab0bb",
         intel: "608d35f68df1eef74c554d4d70c217a5fcc539dfa63f7cee3fcb88042ff8b631"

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
