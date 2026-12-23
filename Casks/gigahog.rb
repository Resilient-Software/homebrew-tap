cask "gigahog" do
  version "0.1.17"
  sha256 "1d9aa3c3487164be49cfa998a9a2501b847959100cbfd20fdd78c1e1060b1976"

  url "https://gigahog.com/releases/#{version}/Gigahog-#{version}.dmg"
  name "Gigahog"
  desc "Disk space analyzer and command-line tool"
  homepage "https://gigahog.com/"

  livecheck do
    url "https://gigahog.com/releases/appcast.json"
    strategy :json do |json|
      json.dig("latest", "version")
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Gigahog.app"

  uninstall quit: "app.gigahog.Gigahog"

  zap launchctl: "app.gigahog.agent",
      trash:     [
        "#{HOMEBREW_PREFIX}/bin/gigahog",
        "~/Library/Application Support/Gigahog",
        "~/Library/Caches/app.gigahog.Gigahog",
        "~/Library/HTTPStorages/app.gigahog.Gigahog",
        "~/Library/LaunchAgents/app.gigahog.agent.plist",
        "~/Library/Preferences/app.gigahog.Gigahog.plist",
      ]

  caveats <<~EOS
    Open Gigahog once to link the `gigahog` command-line tool.

    If you turn on background watching, turn it off before you uninstall.
    The agent runs from its own copy and keeps going without the app:
      #{appdir}/Gigahog.app/Contents/Helpers/gigahog agent uninstall
  EOS
end
