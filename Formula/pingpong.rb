# Written by the release of https://github.com/play-pingpong/pingpong-cli. Changes here are lost.
class Pingpong < Formula
  desc "Run the API tests of a PingPong project, and send requests"
  homepage "https://www.playpingpong.app"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/play-pingpong/pingpong-cli/releases/download/v1.1.0/pingpong-macos-arm64.tar.gz"
      sha256 "8491f99e6fd45df7d228637bf147e1b54645a34daa180612a0a28485149a7e40"
    end
    on_intel do
      url "https://github.com/play-pingpong/pingpong-cli/releases/download/v1.1.0/pingpong-macos-x64.tar.gz"
      sha256 "25c61cb40f420ac83a7298c11389e3d597f3a88d28de3d6c7dbd6724faffcdab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/play-pingpong/pingpong-cli/releases/download/v1.1.0/pingpong-linux-arm64.tar.gz"
      sha256 "905838b15f248683a39f49d209dbfa9e4f8b0d0aca67231d8ef734ee75818db3"
    end
    on_intel do
      url "https://github.com/play-pingpong/pingpong-cli/releases/download/v1.1.0/pingpong-linux-x64.tar.gz"
      sha256 "d383ef452f2c97d9e07cb7ee38de0494dc28fd54d846c8f526e1adfebc601d66"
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
