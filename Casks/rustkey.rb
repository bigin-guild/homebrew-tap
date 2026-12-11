cask "rustkey" do
  version "0.5.6"
  sha256 "230e00d9f90a2f3af7e9638c12a68e2195d5305f687ed8e5365c420b1e90e189"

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
