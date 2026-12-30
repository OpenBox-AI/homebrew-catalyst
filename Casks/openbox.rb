cask "openbox" do
  arch arm: "arm64", intel: "amd64"

  version "0.3.4"
  sha256 arm:   "730671187565913a7dda3c2f10ee04afc6f5d0358ee4ee787d5744b75b286337",
         intel: "c7e065b63bd722128fb36a662517d5642274676aa1463637f187922d43b2abc1"

  url "https://github.com/OpenBox-AI/catalyst/releases/download/v#{version}/OpenBox-#{arch}.zip"
  name "OpenBox Catalyst"
  desc "Checks what coding agents are about to do"
  homepage "https://github.com/OpenBox-AI/catalyst"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Catalyst.app"

  uninstall quit: "ai.openbox.desktop"

  # The app's own window data only. ~/.openbox (history, rules) and the
  # administrator-owned hooks belong to `openbox uninstall`.
  zap trash: [
    "~/Library/Application Support/ai.openbox.desktop",
    "~/Library/Caches/ai.openbox.desktop",
    "~/Library/Preferences/ai.openbox.desktop.plist",
    "~/Library/WebKit/ai.openbox.desktop",
  ]

  caveats <<~EOS
    Open Catalyst to finish setup: it connects your coding agents and asks for
    an administrator once.

    Before removing this cask, turn protection off: in Catalyst, choose
    Settings > General > Remove Catalyst > Uninstall. `brew uninstall` removes
    only the app, and the hooks that check your agents keep running without it.
  EOS
end
