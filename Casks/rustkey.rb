cask "rustkey" do
  version "0.5.13"
  sha256 "d22f5c3bada71b9b99a71d014afc7878f984b13f4b06b1a623100ca200026cf8"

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
