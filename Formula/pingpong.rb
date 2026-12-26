# Written by the release of https://github.com/play-pingpong/pingpong-cli. Changes here are lost.
class Pingpong < Formula
  desc "Run the API tests of a PingPong project, and send requests"
  homepage "https://www.playpingpong.app"
  version "1.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/play-pingpong/pingpong-cli/releases/download/v1.0.2/pingpong-macos-arm64.tar.gz"
      sha256 "0c9aad5601609c79c36670f1af8f7fa516b126a2c5d7628f67584b5d0c5eadd0"
    end
    on_intel do
      url "https://github.com/play-pingpong/pingpong-cli/releases/download/v1.0.2/pingpong-macos-x64.tar.gz"
      sha256 "0624f30c7c5e2f46be5f560af9797866e04b5125deb63309e58f90d0ce41c38c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/play-pingpong/pingpong-cli/releases/download/v1.0.2/pingpong-linux-arm64.tar.gz"
      sha256 "1280684fa1af09f78580fd6948e82bf5fdb2f2ea63a4e7246aa46675d5004f6e"
    end
    on_intel do
      url "https://github.com/play-pingpong/pingpong-cli/releases/download/v1.0.2/pingpong-linux-x64.tar.gz"
      sha256 "df134dfc24e071e561155ab2b5b3c247b8decf5d86db5388acf4bc37f53615e0"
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
