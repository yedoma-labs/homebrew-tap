class Sippiir < Formula
  desc "Find and clean up the disk space that development tools leave behind"
  homepage "https://github.com/yedoma-labs/sippiir"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/yedoma-labs/sippiir/releases/download/v0.1.0/sippiir-macos-arm64"
      sha256 "5dab7330f0d052e992fd1d60aa91aff67d3ca4293b492c824807b66452481b8c"
    end
    on_intel do
      url "https://github.com/yedoma-labs/sippiir/releases/download/v0.1.0/sippiir-macos-x64"
      sha256 "53fa644802163b70b5896fef20749b14e825f3be3b70c231f525eeb3354b2514"
    end
  end

  on_linux do
    depends_on "glib"
    on_arm do
      url "https://github.com/yedoma-labs/sippiir/releases/download/v0.1.0/sippiir-linux-arm64"
      sha256 "535e3d603897876ff0b9782ef4b555a79dde7e6e6f8804034140b7fc9e761c64"
    end
    on_intel do
      url "https://github.com/yedoma-labs/sippiir/releases/download/v0.1.0/sippiir-linux-x64"
      sha256 "14bd389fe9ee02fc03e5df835f01bc23f616e7f6e7a4519265f1cc49d867918c"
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
