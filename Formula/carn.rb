class Carn < Formula
  desc "Terminal UI for browsing local Claude and Codex session archives"
  homepage "https://github.com/rkuska/carn"
  url "https://github.com/rkuska/carn/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "56a1378fdfee29ca3ea4fc9b9765a66df5e5ddd4e9e68e543ca8dd6826fc834a"
  license "GPL-3.0-only"

  depends_on "go" => :build

  def install
    ldflags = [
      "-s -w",
      "-X github.com/rkuska/carn/internal/app.version=#{version}",
      "-X github.com/rkuska/carn/internal/app.commit=homebrew",
    ].join(" ")

    system "go", "build", *std_go_args(ldflags: ldflags), "."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/carn --version")
  end
end
