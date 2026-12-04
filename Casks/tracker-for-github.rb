cask "tracker-for-github" do
  version "1.3.0"
  sha256 "1ddf9c08ffa9a94327589b869702d3d82c7fe2f221eb6c945bbd3c560354280d"

  url "https://github.com/garoknows/github-tracker/releases/download/v#{version}/Tracker-for-GitHub-#{version}.dmg"
  name "Tracker for GitHub"
  desc "GitHub contribution graph and activity overview in the menu bar and widgets"
  homepage "https://garoknows.github.io/github-tracker/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Tracker for GitHub.app"

  uninstall quit: "io.github.garoknows.tracker"

  zap trash: [
    "~/Library/Application Scripts/io.github.garoknows.tracker",
    "~/Library/Application Scripts/io.github.garoknows.tracker.widgets",
    "~/Library/Containers/io.github.garoknows.tracker",
    "~/Library/Containers/io.github.garoknows.tracker.widgets",
    "~/Library/Group Containers/*.io.github.garoknows.tracker",
  ]
end
