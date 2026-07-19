class Vessel < Formula
  desc "Keyboard-driven terminal UI for Apple's native Mac containers"
  homepage "https://github.com/Laaaaksh/vessel"
  version "0.1.1"
  license "Apache-2.0"

  if Hardware::CPU.arm?
    url "https://github.com/Laaaaksh/vessel/releases/download/v0.1.1/vessel-darwin-arm64.tar.gz"
    sha256 "749d27c6f6bac5548b7d98018540b308639c5c82df54164d05bb2def4055e3d8"
  else
    url "https://github.com/Laaaaksh/vessel/releases/download/v0.1.1/vessel-darwin-amd64.tar.gz"
    sha256 "59c2dbc9657422d31f41a99e78efaf5d704f739685fa9da0c671aad8b54cc584"
  end

  def install
    if Hardware::CPU.arm?
      bin.install "vessel-darwin-arm64" => "vessel"
    else
      bin.install "vessel-darwin-amd64" => "vessel"
    end
  end

  test do
    assert_match "vessel", shell_output("#{bin}/vessel --help 2>&1", 2)
  end
end
