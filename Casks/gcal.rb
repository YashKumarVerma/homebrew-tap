cask "gcal" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.0"
  sha256 arm:   "d9fe94ab00ab707c70d8246cab45e1b2b88d60002c01767f39a870179d3585d3",
         intel: "3a9463bff458f180428cd05457fb08fc1aa1dad9952b1ea02d3a3a17fc084177"

  url "https://github.com/YashKumarVerma/gcal/releases/download/v#{version}/gcal-darwin-#{arch}.tar.gz"
  name "gcal"
  desc "Today's Google Calendar meetings in the terminal, from the private iCal link"
  homepage "https://github.com/YashKumarVerma/gcal"

  binary "gcal"

  # ponytail: unsigned binary; drop this once releases are notarized
  postflight do
    system_command "/usr/bin/xattr", args: ["-d", "com.apple.quarantine", "#{staged_path}/gcal"], must_succeed: false
  end
end
