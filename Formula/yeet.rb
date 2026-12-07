class Yeet < Formula
  desc "Native multiplatform agent CLI/TUI with a built-in Remote web UI"
  homepage "https://github.com/kyooni18/Yeet"
  version "0.2.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.5/yeet-0.2.5-aarch64-apple-darwin.tar.gz"
      sha256 "620515326403866d22d680a9a3ab0fba24b5bf9d13eb317950508cd8b3abe741"
    end
    on_intel do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.5/yeet-0.2.5-x86_64-apple-darwin.tar.gz"
      sha256 "2d2f05b71c4b100ee346a4ec1f077831508a9f19db753af5b20ca319538d0348"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.5/yeet-0.2.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5de295ceb9b39e5c798018ceb0c55d4ffc43f69e2a52006c68551875bee4a8d3"
    end
    on_intel do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.5/yeet-0.2.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "992339b2c9d657396723274aec72a52a7a82d9ec6acbd201050227ce0d61208c"
    end
  end

  def install
    bin.install "bin/yeet"
    (share/"yeet").install "share/yeet/webui" if File.directory?("share/yeet/webui")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/yeet --version")
  end
end
