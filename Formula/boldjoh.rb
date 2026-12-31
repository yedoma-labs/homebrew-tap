class Boldjoh < Formula
  desc "Show which certificates, provisioning profiles and domains expire next"
  homepage "https://github.com/yedoma-labs/boldjoh"
  license "MIT"

  uses_from_macos "curl"

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/yedoma-labs/boldjoh/releases/download/v0.1.0/boldjoh-macos-arm64"
      sha256 "ab29b7b736a79041721712e31ef4055b44ef999d1a44e3684ba3c97ac7a264dd"
    end
    on_intel do
      url "https://github.com/yedoma-labs/boldjoh/releases/download/v0.1.0/boldjoh-macos-x64"
      sha256 "ab1cb68e7165919d2a84294e38a8481241fc6d95c4816e642416e4ff0593e94a"
    end
  end

  on_linux do
    depends_on "openssl@4"
    on_arm do
      url "https://github.com/yedoma-labs/boldjoh/releases/download/v0.1.0/boldjoh-linux-arm64"
      sha256 "0dc9ea1ac18d844df7ef405ee527d9be072a5bc503dcc0892bf10c7affc8ff9c"
    end
    on_intel do
      url "https://github.com/yedoma-labs/boldjoh/releases/download/v0.1.0/boldjoh-linux-x64"
      sha256 "06af071d16d10b0acf68aabdf9f8762344499d387f32abe8b1d01ed84bf5a770"
    end
  end

  def install
    bin.install Dir["boldjoh-*"].first => "boldjoh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/boldjoh --version")
    (testpath/".config").mkpath
    (testpath/".config/boldjoh.conf").write "date 2000-01-01 brew test\n"
    assert_match "brew test", shell_output("#{bin}/boldjoh --within 1", 1)
  end
end
