cask "purr" do
  version "0.1.9"
  sha256 "9ec15b9b570ae4202f1ff8a5d15b5d1db2ad2dbe95ba67d085656738978a6203"

  url "https://github.com/meeshh/purr/releases/download/v#{version}/purr-#{version}-macos-universal.zip"
  name "purr"
  desc "Small, fast GPU terminal with kitty-style layouts and an agent mode"
  homepage "https://github.com/meeshh/purr"

  livecheck do
    url :url
    strategy :github_latest
  end

  # macOS 11 (Big Sur), purr's minimum, is also the oldest release Homebrew runs on.
  depends_on :macos

  app "purr.app"
  binary "#{appdir}/purr.app/Contents/MacOS/purr"

  # This build is signed ad hoc, not notarized.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/purr.app"]
  end

  uninstall quit: "dev.purr.terminal"

  zap trash: "~/Library/Application Support/purr"
end
