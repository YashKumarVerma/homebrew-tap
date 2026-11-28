class Gcal < Formula
  desc "Today's Google Calendar meetings in the terminal, from the private iCal link"
  homepage "https://github.com/YashKumarVerma/gcal"
  version "0.1.1"

  on_arm do
    url "https://github.com/YashKumarVerma/gcal/releases/download/v0.1.1/gcal-darwin-arm64.tar.gz"
    sha256 "f637419b24545554938caaea257e65e63c1f0653a88c392beda55f4e2d2b7d68"
  end
  on_intel do
    url "https://github.com/YashKumarVerma/gcal/releases/download/v0.1.1/gcal-darwin-amd64.tar.gz"
    sha256 "204c01ac0d7b84e748bcf1079598e3c06ab366f0d549d8c31afcbd21176ac7ba"
  end

  depends_on :macos

  def install
    bin.install "gcal"
  end

  test do
    assert_match "PRIVATE_CAL_LINK", shell_output("#{bin}/gcal 2>&1 </dev/null", 1)
  end
end
