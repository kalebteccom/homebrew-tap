cask "browxai" do
  arch arm: "arm64", intel: "x64"

  version "0.29.1"
  sha256 arm:   "2d8cfee7017b280fc729a6ba8c860c2ce7d32c7086d14ca804bd53b2aee0755d",
         intel: "adf5ee909dacfb0eeb3b7ec7f27f58f8eac792ba2885c323da162e797ed9a6f4"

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
