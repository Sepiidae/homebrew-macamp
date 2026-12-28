cask "rustyamp" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.0"
  sha256 arm:   "57d519666e5d54db3ae57efd7f07fe331a0012ebde28927da71805c439770278",
         intel: "27ae837e6bc980bb643f4d7813df208ab91109299a56558c3c6237301b27755e"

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
