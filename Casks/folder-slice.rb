# frozen_string_literal: true

cask "folder-slice" do
  version "1.3.0"
  sha256 "2e742eaa42d0b2adae5ddee09849975733ba73a14dad67733467b2a05f4ada30"

  url "https://github.com/feeeeling/FolderSlice/releases/download/v#{version}/FolderSlice-v#{version}.dmg"
  name "Folder Slice"
  name "边匣"
  desc "Native screen-edge floating folder workspace, QuickLook preview, and drag hub"
  homepage "https://github.com/feeeeling/FolderSlice"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "FolderSlice.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/FolderSlice.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.folderslice.app",
    "~/Library/Caches/com.folderslice.app",
    "~/Library/Preferences/com.folderslice.app.plist",
  ]
end
