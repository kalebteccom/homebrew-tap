cask "browxai" do
  arch arm: "arm64", intel: "x64"

  version "0.32.0"
  sha256 arm:   "18cd9215dc92d08e1295414fb76e28168380d85e9e4c5ffae486cf33f40ef840",
         intel: "06f8b58a4bce6895be825897096fee1a3f07ed08dc721083d50f74429521839c"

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
