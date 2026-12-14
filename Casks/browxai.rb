cask "browxai" do
  arch arm: "arm64", intel: "x64"

  version "0.32.1"
  sha256 arm:   "a8d466f4e206d898000913b4476b040d5c6174a27b3cbe120cd573f0083a749f",
         intel: "513288609996241b6bdb312416c0853ca1462f17c4046fe76ae4cfa4bb27c3c0"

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
            quit:      "com.kalebtec.browxai"

  # The workspace (~/.browxai: profiles, saved logins, replay archives) is user data and stays.
  zap trash: [
    "~/Library/Application Support/Browxai",
    "~/Library/Caches/com.kalebtec.browxai",
    "~/Library/LaunchAgents/com.kalebtec.browxai.agent.plist",
    "~/Library/Preferences/com.kalebtec.browxai.plist",
  ]
end
