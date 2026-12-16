cask "openbox" do
  arch arm: "arm64", intel: "amd64"

  version "0.3.0-rc.10"
  sha256 arm:   "9f443783d93409bd9dd581fe35d0e4f3697ffd053e1134fb6c75a32d21fb3d9f",
         intel: "1bbb84b2c1886161bd202b793a46cae7402498ff28b093ae32519599560bce19"

  url "https://github.com/OpenBox-AI/catalyst/releases/download/v#{version}/OpenBox-#{arch}.zip"
  name "OpenBox Catalyst"
  desc "Checks what coding agents are about to do"
  homepage "https://github.com/OpenBox-AI/catalyst"

  # Releases are pre-releases for now, which the built-in GitHub strategies skip.
  livecheck do
    url "https://github.com/OpenBox-AI/catalyst.git"
    regex(/^v(\d+(?:\.\d+)+(?:-rc\.\d+)?)$/i)
    strategy :git
  end

  depends_on macos: :ventura

  app "OpenBox.app"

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
    Open OpenBox to finish setup: it connects your coding agents and asks for
    an administrator once.

    Before removing this cask, turn protection off: in OpenBox, choose
    Settings > General > Uninstall OpenBox. `brew uninstall` removes only the
    app, and the hooks that check your agents keep running without it.
  EOS
end
