# Written by the release of https://github.com/play-pingpong/pingpong-cli. Changes here are lost.
class Pingpong < Formula
  desc "Run the API tests of a PingPong project, and send requests"
  homepage "https://www.playpingpong.app"
  version "1.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/play-pingpong/pingpong-cli/releases/download/v1.0.1/pingpong-macos-arm64.tar.gz"
      sha256 "0dab22b4e9833c2ec60d9609349d8c4c888408515ac73719ce0d48c800ad02d6"
    end
    on_intel do
      url "https://github.com/play-pingpong/pingpong-cli/releases/download/v1.0.1/pingpong-macos-x64.tar.gz"
      sha256 "aaf080e476c91c7dd6ee433334d88759daf1d5377de2b4c9ecbf43a377b026cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/play-pingpong/pingpong-cli/releases/download/v1.0.1/pingpong-linux-arm64.tar.gz"
      sha256 "462386f2320556a36bc1bfe5dad24cdd483366691ed8ea6c5cddec6752768538"
    end
    on_intel do
      url "https://github.com/play-pingpong/pingpong-cli/releases/download/v1.0.1/pingpong-linux-x64.tar.gz"
      sha256 "65257330867abb231cf2ccaa6c1012ff3841dc993f38d924736b4cf83a22b91d"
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
