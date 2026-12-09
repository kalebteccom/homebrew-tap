cask "browxai" do
  arch arm: "arm64", intel: "x64"

  version "0.29.0"
  sha256 arm:   "f68003074271fe29a3943bb71e5be5eced9ac06cc6610fec6124c356eba99d20",
         intel: "57dec8b09a13ed10de56d551f5ee354f4030140bea15f48058b5ee5064854bc1"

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
