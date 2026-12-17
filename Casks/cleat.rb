cask "cleat" do
  version "0.4.1"
  sha256 "48b95b26e98c12bb371e67fa924873267ef351144af6ec33ff6b8b693930f52f"

  url "https://github.com/LuisRibeiroo/cleat/releases/download/v#{version}/Cleat.zip"
  name "Cleat"
  desc "Menu bar app for app Runs, Devices and logs, with a CLI for agents"
  homepage "https://github.com/LuisRibeiroo/cleat"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "Cleat.app"
  # The command line for agents lives inside the app; this puts it on the PATH.
  binary "#{appdir}/Cleat.app/Contents/Helpers/cleat"

  # The app is signed ad hoc, not notarized, so a quarantine flag would make macOS refuse to open it.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Cleat.app"], must_succeed: false
  end

  # Quitting Cleat ends its Runs (ADR-0006); upgrade from a quiet moment.
  uninstall quit: "io.luisribeiroo.cleat"

  zap trash: [
    "~/Library/Application Support/Cleat",
    "~/Library/Logs/Cleat",
    "~/Library/Preferences/io.luisribeiroo.cleat.plist",
  ]
end
