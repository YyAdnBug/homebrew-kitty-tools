cask "kitty-tools" do
  arch arm: "arm64", intel: "x86_64"

  version "0.11.0"
  sha256 arm:   "d009b06df135ec7ff493aa2d97d7e4b3418ddd6967deed23f5fa96909eeb7e7d",
         intel: "68813f1da98ccee51ebd158a982ec50ea61af532cb6bdda5de38f8e9dc8ec0da"

  url "https://github.com/YyAdnBug/kitty-tools/releases/download/macos-v#{version}/Kitty.Tools_#{version}_#{arch}.dmg"
  name "Kitty Tools"
  desc "Menu bar toolkit for clipboard history, translation and screenshots"
  homepage "https://yyadnbug.github.io/kitty-tools/"

  livecheck do
    url :url
    regex(/^macos-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Kitty Tools.app"

  uninstall quit: "com.yy.kitty-tools.native"

  # Keeps ~/Library/Application Support/com.yy.kitty-tools.native on purpose:
  # clipboard history, notes and backups live there.
  zap trash: [
    "~/Library/Application Scripts/com.yy.kitty-tools.native.finder",
    "~/Library/Caches/com.yy.kitty-tools.native",
    "~/Library/Containers/com.yy.kitty-tools.native.finder",
    "~/Library/HTTPStorages/com.yy.kitty-tools.native",
    "~/Library/HTTPStorages/com.yy.kitty-tools.native.binarycookies",
    "~/Library/Preferences/com.yy.kitty-tools.native.plist",
    "~/Library/Saved Application State/com.yy.kitty-tools.native.savedState",
  ]
end
