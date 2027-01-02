# Written by the release of https://github.com/play-pingpong/pingpong-cli. Changes here are lost.
class Pingpong < Formula
  desc "Run the API tests of a PingPong project, and send requests"
  homepage "https://www.playpingpong.app"
  version "1.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/play-pingpong/pingpong-cli/releases/download/v1.1.1/pingpong-macos-arm64.tar.gz"
      sha256 "997756e428a19006901919fc32212e0dabe350309d672a0a8792b2183f8397a4"
    end
    on_intel do
      url "https://github.com/play-pingpong/pingpong-cli/releases/download/v1.1.1/pingpong-macos-x64.tar.gz"
      sha256 "6167df64d4b1f011a0e9ff2fc9b66d7639ad95c8623c243801850d1370b66414"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/play-pingpong/pingpong-cli/releases/download/v1.1.1/pingpong-linux-arm64.tar.gz"
      sha256 "14bcfc79ae68d084d00954b68c2ce0120b833315d491f04001966bae39e8414e"
    end
    on_intel do
      url "https://github.com/play-pingpong/pingpong-cli/releases/download/v1.1.1/pingpong-linux-x64.tar.gz"
      sha256 "4bcb6eb88d0ba6b0830df5c7ea4d947559aa49b99fa468467b823196d9c0a207"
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
