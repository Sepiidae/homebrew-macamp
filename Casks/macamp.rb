cask "macamp" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.0"
  sha256 arm:   "d43020a0c93b7fdbe609fd18a916c40fc697013048461ae8d11204ed51e6c56a",
         intel: "1d1a1b00add5a570891fb4cdb46eabd039839afdf1b9413f545b25e31c0ea99e"

  url "https://github.com/Sepiidae/macamp/releases/download/v#{version}/macamp-macos-#{arch}.dmg"
  name "MacAmp"
  desc "Classic-style media player with visualizations, skins, live TV and an MCP server"
  homepage "https://github.com/Sepiidae/macamp"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "MacAmp.app"
  binary "#{appdir}/MacAmp.app/Contents/MacOS/macamp"

  # The app is ad-hoc signed, not notarized: clear the download quarantine so it opens.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/MacAmp.app"]
  end

  zap trash: "~/Library/Application Support/MacAmp"

  caveats <<~EOS
    MacAmp plays most formats on its own. For video, live TV and uncommon audio formats:
      brew install ffmpeg
  EOS
end
