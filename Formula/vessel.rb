class Vessel < Formula
  desc "Keyboard-driven terminal UI for Apple's native Mac containers"
  homepage "https://github.com/Laaaaksh/vessel"
  version "0.1.0"
  license "Apache-2.0"

  if Hardware::CPU.arm?
    url "https://github.com/Laaaaksh/vessel/releases/download/v0.1.0/vessel-darwin-arm64.tar.gz"
    sha256 "58f63c4ca3348fc19ff7d98a6673a3e687b47c31d9b78d5ed1bca753830da3c0"
  else
    url "https://github.com/Laaaaksh/vessel/releases/download/v0.1.0/vessel-darwin-amd64.tar.gz"
    sha256 "d9288855460f2a7f66aae5dc0e6447a9618aae67928746b797c9c51528c1f9e5"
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
