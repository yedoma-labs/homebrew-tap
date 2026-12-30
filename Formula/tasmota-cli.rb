class TasmotaCli < Formula
  desc "Find Tasmota devices and calibrate their energy readings, also via MCP"
  homepage "https://github.com/yedoma-labs/tasmota-cli"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/yedoma-labs/tasmota-cli/releases/download/v2.4.0/tasmota-cli-macos-arm64"
      sha256 "c2ed9be60dfbd98d0287ba355883f497a7c09f6591c31fdd47152b613bc7abce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yedoma-labs/tasmota-cli/releases/download/v2.4.0/tasmota-cli-linux-arm64"
      sha256 "9a07cd5810f3b8e340157ebeb657d924c613283d79d234d8936f03c975713e64"
    end
    on_intel do
      url "https://github.com/yedoma-labs/tasmota-cli/releases/download/v2.4.0/tasmota-cli-linux-x64"
      sha256 "51f193140d222138cbf671e85369aa1c34f657aec745712998d5d5a7f91c5bc2"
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
