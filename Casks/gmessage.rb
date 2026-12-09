cask "gmessage" do
  version "1.0.21"
  sha256 "9986aebae9c0cba9aadecdbbe0214610a24efb6e9b3682384801fe4d0fe95d6a"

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
