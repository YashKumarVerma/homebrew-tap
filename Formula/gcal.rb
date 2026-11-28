class Gcal < Formula
  desc "Today's Google Calendar meetings in the terminal, from the private iCal link"
  homepage "https://github.com/YashKumarVerma/gcal"
  url "https://github.com/YashKumarVerma/gcal/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "266fe72599eba0741ddfe033604aa57cb36d2897e261a5c33c1de85ec21c7806"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "PRIVATE_CAL_LINK", shell_output("#{bin}/gcal 2>&1", 1)
  end
end
