cask "rustkey" do
  version "0.4.7"
  sha256 "b327039f0e3e7f601f3e0dd3323ef92fb6360eeeb9249405bd8ab3eb3fc2f9bc"

  url "https://github.com/bigin-guild/rustkey/releases/download/v#{version}/Rustkey.dmg"
  name "Rustkey"
  desc "Vietnamese Telex and VNI input method"
  homepage "https://github.com/bigin-guild/rustkey"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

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
