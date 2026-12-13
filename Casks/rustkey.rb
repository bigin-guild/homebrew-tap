cask "rustkey" do
  version "0.5.9"
  sha256 "37872496661664c5f1071761cee6f59327093283181b1bc515ae238531d85fc6"

  url "https://github.com/bigin-guild/rustkey/releases/download/v#{version}/Rustkey.dmg"
  name "Rustkey"
  desc "Vietnamese Telex and VNI input method"
  homepage "https://github.com/bigin-guild/rustkey"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Rustkey.app"

  uninstall quit: "dev.rustkey.app"

  zap trash: [
    "~/Library/Application Support/Rustkey",
    "~/Library/Preferences/dev.rustkey.app.plist",
  ]

  caveats <<~EOS
    Rustkey needs Accessibility access to read the keyboard. Open Rustkey, then
    turn it on in System Settings → Privacy & Security → Accessibility.
  EOS
end
