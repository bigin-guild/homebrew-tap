cask "rustkey" do
  version "0.1.0"
  sha256 "a6cd665edefcd6a509be6e3e616ab546ff1c7b8d8cc5a5389425f7bd1a6e12db"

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
