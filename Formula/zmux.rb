class Zmux < Formula
  desc "A TUI focused on managing any kind of archive on UNIX compatible systems"
  homepage File.join("https://github.com", "tiberiu-dascal", "zmux")
  url "https://github.com/tiberiu-dascal/zmux/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "e40f1070640e2ca9d7eea6f5f69ae1d4b8c36f603f53af8be8a7942a20402d3c"
  license "MIT"
  head File.join("https://github.com", "tiberiu-dascal", "zmux.git"), branch: "main"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    ldflags = %W[
      -s -w
      -X main.version=#{version}
    ]
    system "go", "build", *std_go_args(ldflags:), "./cmd/zmux"
  end

  test do
    assert_predicate bin/"zmux", :executable?
  end
end
