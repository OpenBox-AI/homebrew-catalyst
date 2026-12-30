cask "openbox" do
  arch arm: "arm64", intel: "amd64"

  version "0.3.0-rc.11"
  sha256 arm:   "e930be7309c3c5af319a2c4f0211d990bdf11bb672b401c016a06d95e31754da",
         intel: "8bced9f7741fd6eaeadbacd7e1e0d296bb675d6c54dbd9ed4bc568b8c9ab6e9a"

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
