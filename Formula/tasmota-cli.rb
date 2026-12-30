class TasmotaCli < Formula
  desc "Find Tasmota devices and calibrate their voltage readings"
  homepage "https://github.com/yedoma-labs/tasmota-cli"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/yedoma-labs/tasmota-cli/releases/download/v2.1.0/tasmota-cli-macos-arm64"
      sha256 "9408611f8b1a61a0719f3321e2f4dabf304c65b0b94a973f541de5dcbb1b966b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yedoma-labs/tasmota-cli/releases/download/v2.1.0/tasmota-cli-linux-arm64"
      sha256 "9162554458a5f4a6755c550ce9271b3fc45ceb71f5e07a17f27cbe557d4e59fa"
    end
    on_intel do
      url "https://github.com/yedoma-labs/tasmota-cli/releases/download/v2.1.0/tasmota-cli-linux-x64"
      sha256 "a1d3a37daee46d97ef6b5c062da13b6f7289d0058e70db01e931d37d0bba9d60"
    end
  end

  def install
    bin.install Dir["tasmota-cli-*"].first => "tasmota-cli"
  end

  test do
    assert_match "Tasmota", shell_output("#{bin}/tasmota-cli --help")
  end
end
