# SPDX-License-Identifier: MIT
# Managed by .github/workflows/release.yml in AlmanacCode/CanYouSeeMyScreen.
cask "canyouseemyscreen" do
  version "0.6.0"
  sha256 "15527905d836588841e318fd0e354473fcb29e909fd0b66496b2953e17382e4f"

  url "https://github.com/AlmanacCode/CanYouSeeMyScreen/releases/download/v#{version}/CanYouSeeMyScreen-#{version}.dmg"
  name "Can You See My Screen"
  desc "Hold a shortcut, show your screen and talk — your agent sees what you meant"
  homepage "https://github.com/AlmanacCode/CanYouSeeMyScreen"

  depends_on macos: :sequoia

  app "Can You See My Screen.app"
  binary "#{appdir}/Can You See My Screen.app/Contents/Helpers/see"

  caveats <<~EOS
    Open Can You See My Screen from Applications to finish setup.
  EOS

  uninstall quit: "dev.almanac.cysms"

  zap trash: [
    "~/.agents/skills/see-my-screen",
    "~/.claude/skills/see-my-screen",
    "~/.cursor/skills/see-my-screen",
    "~/.gemini/skills/see-my-screen",
    "~/.local/bin/see",
    "~/Library/Preferences/dev.almanac.cysms.plist",
    "~/Library/Caches/dev.almanac.cysms",
  ]
end
