class Yeet < Formula
  desc "Native multiplatform agent CLI/TUI with a built-in Remote web UI"
  homepage "https://github.com/kyooni18/Yeet"
  version "0.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.2/yeet-0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "af77c2f6a54d6923b85961b6785fd070a78a7a13d6b6aef9ecd7ee18988a5574"
    end
    on_intel do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.2/yeet-0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "c5345d38b989ba7a7098c53e75e0c8d2768f00d0c3e2b0fa77efede1f7cb3a85"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.2/yeet-0.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "11da133fa496c08918f8034cbc41ca9ac4520be8637cbc3e91b4eb678ea83ddd"
    end
    on_intel do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.2/yeet-0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1be16ad91da2e1e49520eb35976d516cedaeae977f91fb05933554b3e3321798"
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
