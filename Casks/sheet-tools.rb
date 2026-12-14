# GENERATED from desktop/packaging/homebrew/sheet-tools.rb.tmpl by desktop/tools/render-cask.mjs.
# Edit the template in org-quicko/sheet-json, not this file: the desktop
# Homebrew workflow overwrites it on every published release.
cask "sheet-tools" do
  arch arm: "arm64", intel: "x64"

  version "2026.12.15"
  sha256 arm:   "1b844ef649f0843f77e8f749afa5200910490f327751a6a831cfd137f80b5ed6",
         intel: "d2451a1d19ecbc77ba0b7f85f2eff620c0c69811ca152bd72e9cfe8a132b5087"

  url "https://github.com/org-quicko/sheet-json/releases/download/v#{version}/Sheet-Tools-mac-#{arch}.zip"
  name "Sheet Tools"
  desc "Keyboard-first workbench for sheet-json workbooks and schemas"
  homepage "https://github.com/org-quicko/sheet-json"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Sheet Tools.app"

  # The release builds are not signed or notarized, so Gatekeeper refuses to
  # open the app while the quarantine attribute is set. Remove this stanza when
  # the builds are signed.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Sheet Tools.app"]
  end

  zap trash: [
    "~/Library/Application Support/Sheet Tools",
    "~/Library/Caches/org.quicko.sheet-tools",
    "~/Library/Caches/org.quicko.sheet-tools.ShipIt",
    "~/Library/Logs/Sheet Tools",
    "~/Library/Preferences/org.quicko.sheet-tools.plist",
    "~/Library/Saved Application State/org.quicko.sheet-tools.savedState",
  ]
end
