class TasmotaCli < Formula
  desc "Find Tasmota devices and calibrate their energy readings, also via MCP"
  homepage "https://github.com/yedoma-labs/tasmota-cli"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/yedoma-labs/tasmota-cli/releases/download/v2.2.0/tasmota-cli-macos-arm64"
      sha256 "96aabe3b60ea1812cd4c5887b74d9935f800975349bb5be9dca4b58a8d155ef1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yedoma-labs/tasmota-cli/releases/download/v2.2.0/tasmota-cli-linux-arm64"
      sha256 "b9b9afc3a020fb33ae4c3983c69c44bc9edf013db322457200476384946402cf"
    end
    on_intel do
      url "https://github.com/yedoma-labs/tasmota-cli/releases/download/v2.2.0/tasmota-cli-linux-x64"
      sha256 "6a2cac6b73c7aed9ef6d241ed736fa1ccec726d9bfb05afa7f72d047c87b0ac6"
    end
  end

  def install
    bin.install Dir["tasmota-cli-*"].first => "tasmota-cli"
  end

  test do
    assert_match "Tasmota", shell_output("#{bin}/tasmota-cli --help")
  end
end
