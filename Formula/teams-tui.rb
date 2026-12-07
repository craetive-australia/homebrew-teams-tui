class TeamsTui < Formula
  desc "Terminal User Interface for Microsoft Teams using Microsoft Graph API"
  homepage "https://github.com/craetive-australia/teams-tui"
  version "0.1.8"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/craetive-australia/teams-tui/releases/download/v0.1.8/teams-tui-macos-arm64.tar.gz"
    sha256 "c1feb54071d68580df0427ad78faf1f58a1ca266fc39f82022c0900edadd3203"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/craetive-australia/teams-tui/releases/download/v0.1.8/teams-tui-macos-amd64.tar.gz"
    sha256 "8eeb42245f039a4460ffc4881fd6e903240bd2928ee99f5c9751888096096019"
  elsif OS.linux?
    url "https://github.com/craetive-australia/teams-tui/releases/download/v0.1.8/teams-tui-linux-amd64.tar.gz"
    sha256 "63da9e85ebbd9ad6c5ceac7b99e9ca7738f70fe0fac2f64dc0d6dcf5205cb51b"
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "teams-tui-macos-arm64" => "teams-tui"
    elsif OS.mac? && Hardware::CPU.intel?
      bin.install "teams-tui-macos-amd64" => "teams-tui"
    elsif OS.linux?
      bin.install "teams-tui-linux-amd64" => "teams-tui"
    end
  end
end
