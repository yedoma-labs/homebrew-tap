class Sippiir < Formula
  desc "Find and clean up the disk space that development tools leave behind"
  homepage "https://github.com/yedoma-labs/sippiir"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/yedoma-labs/sippiir/releases/download/v0.1.1/sippiir-macos-arm64"
      sha256 "cbfeecaa627a99c4d67321d9d8fa312bab4ec8d6bb75a7ef98840ecfaf5d6b52"
    end
    on_intel do
      url "https://github.com/yedoma-labs/sippiir/releases/download/v0.1.1/sippiir-macos-x64"
      sha256 "9e270174d1fc43e3bfbd650e680b6e18c5a2d5647dfc6d96eb05040a9c9d4b5a"
    end
  end

  on_linux do
    depends_on "glib"
    on_arm do
      url "https://github.com/yedoma-labs/sippiir/releases/download/v0.1.1/sippiir-linux-arm64"
      sha256 "9c7b61eb6cb5266da04bfff832234b3c7ac00913dbeff5f86545a9bb085ea111"
    end
    on_intel do
      url "https://github.com/yedoma-labs/sippiir/releases/download/v0.1.1/sippiir-linux-x64"
      sha256 "87899779280ffc404ba6018a47f757455cf5829b47bce8f6f748cf5debdd6d94"
    end
  end

  def install
    bin.install Dir["sippiir-*"].first => "sippiir"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sippiir --version")
    (testpath/"app/node_modules/dep").mkpath
    (testpath/"app/package.json").write "{}"
    assert_match "node_modules", shell_output("#{bin}/sippiir scan --all #{testpath}/app")
  end
end
