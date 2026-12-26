# Written by the release of https://github.com/play-pingpong/pingpong-cli. Changes here are lost.
class Pingpong < Formula
  desc "Run the API tests of a PingPong project, and send requests"
  homepage "https://www.playpingpong.app"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/play-pingpong/pingpong-cli/releases/download/v1.0.0/pingpong-macos-arm64.tar.gz"
      sha256 "becbb07c4435424fdd549f540d68b4f5edae5afe108cbb4a000a2720fc28aac1"
    end
    on_intel do
      url "https://github.com/play-pingpong/pingpong-cli/releases/download/v1.0.0/pingpong-macos-x64.tar.gz"
      sha256 "c5c5a1e3c0251171cc504f89ab96da0eb24895639542a999b01164f6b12af0b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/play-pingpong/pingpong-cli/releases/download/v1.0.0/pingpong-linux-arm64.tar.gz"
      sha256 "b3e82d316fa0a426c3811f1238323d4e33139e3f83aabe172f6fed5a141b14ab"
    end
    on_intel do
      url "https://github.com/play-pingpong/pingpong-cli/releases/download/v1.0.0/pingpong-linux-x64.tar.gz"
      sha256 "3eb31347714cb62f0093a02c5f336d3d9376b2b00ee7e9906f938efc891f7724"
    end
  end

  def install
    bin.install "pingpong"
    prefix.install "THIRD-PARTY-LICENSES.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pingpong --version")
  end
end
