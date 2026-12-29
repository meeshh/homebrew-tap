cask "purr" do
  version "0.1.17"
  sha256 "bf2cd07b71ce1e4285d9b2f3cf85e2f51bf7eb5c1223f4f96eb130ea5dae970a"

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

  # brew upgrade runs `uninstall quit:` and would close purr mid-upgrade, so it has none.
  # zap runs only on `brew uninstall --zap`.
  zap quit:  "dev.purr.terminal",
      trash: "~/Library/Application Support/purr"
end
