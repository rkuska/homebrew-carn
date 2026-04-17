class Carn < Formula
  desc "Terminal UI for browsing local Claude and Codex session archives"
  homepage "https://github.com/rkuska/carn"
  url "https://github.com/rkuska/carn/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "c3453a985f3cad8caf44a73c42bd671d936266a5cf79eb5a66ac42f463a887df"
  license "GPL-3.0-only"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X github.com/rkuska/carn/internal/app.version=#{version} -X github.com/rkuska/carn/internal/app.commit=homebrew"

    system "go", "build", *std_go_args(ldflags: ldflags), "."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/carn --version")
  end
end
