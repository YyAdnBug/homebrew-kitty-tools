cask "kitty-tools" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.0"
  sha256 arm:   "2075619fb3a74c60cc8b13170e1b885f32ad882bd9071783f2a4ec0aac21ef9a",
         intel: "5e27cccc0a48dcc81964deb4b0d4b24250f6e7cf47e15c58513aa95ef28e0848"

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
