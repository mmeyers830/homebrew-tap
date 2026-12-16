cask "gmessage" do
  version "1.0.27"
  sha256 "36fc5f5ba8c20b5aea0901c47e5bd2af68a5b99b20a9e06b14b8e965c10b4516"

  url "https://github.com/mmeyers830/gmessage/releases/download/v#{version}/GMessage-#{version}-universal.zip"
  name "GMessage"
  desc "Native macOS SwiftUI client for Google Messages (SMS, MMS, and RCS)"
  homepage "https://github.com/mmeyers830/gmessage"

  depends_on macos: ">= :sonoma"

  app "GMessage.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/GMessage.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/GMessage",
    "~/Library/Preferences/com.gmessage.mac.plist",
  ]
end
