cask "gmessage" do
  version "1.0.19"
  sha256 "422ebb93aa0c99a4575ff7023478a1d0272c64938908ffd86e21c1957c893a2f"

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
