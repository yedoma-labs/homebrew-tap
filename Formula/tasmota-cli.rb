class TasmotaCli < Formula
  desc "Find Tasmota devices and calibrate their energy readings, also via MCP"
  homepage "https://github.com/yedoma-labs/tasmota-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yedoma-labs/tasmota-cli/releases/download/v2.5.0/tasmota-cli-macos-arm64"
      sha256 "4842704a10ed55fe845ae26bb2ae88a29fca96a41d17a266e79fb2c28a34f4e0"
    end
    on_intel do
      url "https://github.com/yedoma-labs/tasmota-cli/releases/download/v2.5.0/tasmota-cli-macos-x64"
      sha256 "8e90d4e6cd54a12a329d49a8430eabde3577cc94558954899a1a412994b0d5fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yedoma-labs/tasmota-cli/releases/download/v2.5.0/tasmota-cli-linux-arm64"
      sha256 "efc719c907aa859f303c256d52a1dec4d147c7322f918106609cabeeb29613a5"
    end
    on_intel do
      url "https://github.com/yedoma-labs/tasmota-cli/releases/download/v2.5.0/tasmota-cli-linux-x64"
      sha256 "9b28d3732b27b62fdbd33814c0702e499fe70a70f5d196f186bbf3c875670d71"
    end
  end

  def install
    bin.install Dir["tasmota-cli-*"].first => "tasmota-cli"
  end

  test do
    assert_match "Tasmota", shell_output("#{bin}/tasmota-cli --help")
    assert_match version.to_s, shell_output("#{bin}/tasmota-cli --version")
  end
end
