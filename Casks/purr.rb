cask "purr" do
  version "0.1.11"
  sha256 "ec6bb1297541c536b32979341ec5ff54e080be363af8ccd7ee8e9930054dda12"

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

  # purr updates itself, so Homebrew needn't upgrade it.
  auto_updates true

  app "purr.app"
  binary "#{appdir}/purr.app/Contents/MacOS/purr"

  # This build is signed ad hoc, not notarized.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/purr.app"]
  end

  uninstall quit: "dev.purr.terminal"

  zap trash: "~/Library/Application Support/purr"
end
