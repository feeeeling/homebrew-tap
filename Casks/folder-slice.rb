# frozen_string_literal: true

cask "folder-slice" do
  version "1.3.1"
  sha256 "2024aa8fb207e2a0192f50073c525bc6dade75f6db2b2a5786202442d77ea032"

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
  depends_on macos: :sonoma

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
