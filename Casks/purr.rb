cask "purr" do
  version "0.1.0"
  sha256 "b436ce4f7bcda8c5e67fdc1c8f17189616f27665231ade9435f3af69029ff21a"

  url "https://github.com/meeshh/purr/releases/download/v#{version}/purr-#{version}-macos-universal.zip"
  name "purr"
  desc "Small, fast GPU terminal with kitty-style layouts and an agent mode"
  homepage "https://github.com/meeshh/purr"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "purr.app"
  binary "#{appdir}/purr.app/Contents/MacOS/purr"

  # This build is signed ad hoc, not notarized.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/purr.app"]
  end

  uninstall quit: "dev.purr.terminal"

  zap trash: "~/Library/Application Support/purr"
end
