cask "rustkey" do
  version "0.2.0"
  sha256 "d3e5c87398e98c8863ac3667358ece7651ddbb105465cd81bf8bc03077f33ab6"

  url "https://github.com/bigin-io/rustkey/releases/download/v#{version}/Rustkey.dmg"
  name "Rustkey"
  desc "Vietnamese Telex input method"
  homepage "https://github.com/bigin-io/rustkey"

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
