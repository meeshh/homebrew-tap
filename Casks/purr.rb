cask "purr" do
  version "0.1.13"
  sha256 "70507a25f440aaee9cd264d3010adfcb30200c795cbb28f700f092f7707c17a5"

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
