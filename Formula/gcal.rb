class Gcal < Formula
  desc "Today's Google Calendar meetings in the terminal, from the private iCal link"
  homepage "https://github.com/YashKumarVerma/gcal"
  url "https://github.com/YashKumarVerma/gcal/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "dbb7525f7ffa4573b33553ef878780a73f66321f7748e1d34ce05fb83c4a6381"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "PRIVATE_CAL_LINK", shell_output("#{bin}/gcal 2>&1 </dev/null", 1)
  end
end
