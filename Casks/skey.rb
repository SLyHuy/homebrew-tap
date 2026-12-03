# frozen_string_literal: true

cask "skey" do
  version "0.3.0"
  sha256 "ca49f95f95e308072d108ce65e5a89f432da5cabbe458250147b1306af6c8df5"

  url "https://github.com/SLyHuy/SKey/releases/download/v#{version}/SKey-#{version}.dmg"
  name "SKey"
  desc "Minimal Vietnamese Telex input method for macOS, tuned for developers"
  homepage "https://github.com/SLyHuy/SKey"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "SKey.app"

  uninstall quit: "com.huyly.skey"

  zap trash: [
    "~/Library/Preferences/com.huyly.skey.plist",
  ]

  caveats <<~EOS
    SKey is free and ad-hoc signed (not notarized by Apple).
    On first launch, macOS Gatekeeper will block it. Either:
      1. Open System Settings -> Privacy & Security and click "Open Anyway", or
      2. Run: xattr -dr com.apple.quarantine /Applications/SKey.app

    SKey requires Accessibility permission (System Settings -> Privacy & Security
    -> Accessibility). Because each ad-hoc build has a new signature, click
    "Làm mới quyền" in SKey's setup window and re-enable SKey after upgrading.
  EOS
end
