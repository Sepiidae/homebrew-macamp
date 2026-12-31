cask "rustyamp" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.1"
  sha256 arm:   "3e9354c350263407d290f163e799d630f7e79810e3b8faac5cf3e5883722afaf",
         intel: "30cdcbc3eb63a25ed26477f1c8950af3c517b722a8355cf90f99df1b76127ce1"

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
