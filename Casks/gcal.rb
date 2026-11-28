cask "gcal" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.1"
  sha256 arm:   "f637419b24545554938caaea257e65e63c1f0653a88c392beda55f4e2d2b7d68",
         intel: "204c01ac0d7b84e748bcf1079598e3c06ab366f0d549d8c31afcbd21176ac7ba"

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
