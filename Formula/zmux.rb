class Zmux < Formula
  desc "Terminal multiplexer session manager"
  homepage File.join("https://github.com", "tiberiu-dascal", "zmux")
  url File.join("https://github.com", "tiberiu-dascal", "zmux", "archive", "refs", "tags", "v0.1.tar.gz")
  sha256 "634196caa1cbb0c93a3ce84e16677708acfc434a94f9e6689ca4fe0edfa9c0fd"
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
