cask "rapidraw" do
  version "1.7.5"
  sha256 "a74d05e9af97b8b854abfbb7d47347c587729ef8c54d9b7bdb7e9dae77755d06"

  url "https://github.com/CyberTimon/RapidRAW/releases/download/v#{version}/02_RapidRAW_v#{version}_macos-15_aarch64.dmg"

  name "RapidRAW"
  desc "Non-destructive RAW photo editor"
  homepage "https://github.com/CyberTimon/RapidRAW"

  depends_on arch: :arm
  depends_on macos: :sequoia

  app "RapidRAW.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "RapidRAW.app"],
        base: :appdir
  end
end
