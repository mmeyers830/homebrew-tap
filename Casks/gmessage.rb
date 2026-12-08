cask "gmessage" do
  version "1.0.18"
  sha256 "9ac516974e0a7309739b23d74e3dac8e0b60d11a3204b7bc51c12b40a90d8293"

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
