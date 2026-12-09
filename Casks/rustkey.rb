cask "rustkey" do
  version "0.5.1"
  sha256 "55390c432928b30d8381bab53f5eefa5c3f4716c73a2ad9c084db2207497539a"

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
