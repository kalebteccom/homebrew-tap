cask "browxai" do
  arch arm: "arm64", intel: "x64"

  version "0.38.1"
  sha256 arm:   "d91c9732c337f42369699ac06811d9abcf5ca1a06bf631a2f9c674c4f302ad04",
         intel: "ee5038609c529164d33356752a79dc0503d9e45b6c22d0af3e3b01c48adebaca"

  url "https://github.com/kalebteccom/browxai/releases/download/v#{version}/browxai-#{version}-macos-#{arch}.zip",
      verified: "github.com/kalebteccom/browxai/"
  name "Browxai"
  desc "Browser control for AI agents, hosted by a signed app"
  homepage "https://browxai.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Browxai.app"
  binary "#{appdir}/Browxai.app/Contents/Resources/bin/browxai"

  uninstall launchctl: "com.kalebtec.browxai.agent",
            quit:      ["com.kalebtec.browxai", "com.kalebtec.browxai.desktop-helper"]

  # The workspace (~/.browxai: profiles, saved logins, replay archives) is user data and stays.
  zap trash: [
    "~/Library/Application Support/Browxai",
    "~/Library/Caches/com.kalebtec.browxai",
    "~/Library/LaunchAgents/com.kalebtec.browxai.agent.plist",
    "~/Library/Preferences/com.kalebtec.browxai.plist",
  ]
end
