cask "gcal" do
  arch arm: "arm64", intel: "amd64"

  version "0.3.0"
  sha256 arm:   "e4724886aecad1782b1eaf1de32e77b6a3fdee3289982d811d4574cca8d55559",
         intel: "750d91d07f6f94863a6251c0d20bde063d7b33a632bbd3ad9edbfd539260a812"

  url "https://github.com/YashKumarVerma/gcal/releases/download/v#{version}/gcal-darwin-#{arch}.tar.gz"
  name "gcal"
  desc "Google Calendar in the terminal and menu bar: day and month views, join calls"
  homepage "https://github.com/YashKumarVerma/gcal"

  binary "gcal"

  # ponytail: unsigned binary; drop this once releases are notarized
  postflight_steps do
    run "/usr/bin/xattr", args: ["-d", "com.apple.quarantine", "{{staged_path}}/gcal"], must_succeed: false
  end
end
