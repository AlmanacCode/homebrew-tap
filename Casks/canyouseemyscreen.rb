# SPDX-License-Identifier: MIT
# Managed by .github/workflows/release.yml in AlmanacCode/CanYouSeeMyScreen.
cask "canyouseemyscreen" do
  version "0.7.0"
  sha256 "c5c60f8b12c249e9e8130b53386a921fcf96cd940863d4995cd8d3d29b4b3c03"

  url "https://github.com/AlmanacCode/CanYouSeeMyScreen/releases/download/v#{version}/CanYouSeeMyScreen-#{version}.dmg"
  name "Can You See My Screen"
  desc "Hold a shortcut, show your screen and talk — your agent sees what you meant"
  homepage "https://github.com/AlmanacCode/CanYouSeeMyScreen"

  auto_updates true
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
