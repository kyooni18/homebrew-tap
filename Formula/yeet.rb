class Yeet < Formula
  desc "Native multiplatform agent CLI/TUI with a built-in Remote web UI"
  homepage "https://github.com/kyooni18/Yeet"
  version "0.2.7"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.7/yeet-0.2.7-aarch64-apple-darwin.tar.gz"
      sha256 "56230f086c461c784cf8653778c214c6495507350e4ebf35da63a2483dc73315"
    end
    on_intel do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.7/yeet-0.2.7-x86_64-apple-darwin.tar.gz"
      sha256 "8caa8eace313e89c076005c353028959d672d0de5bdf01fbbc7dc790e4057e49"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.7/yeet-0.2.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "44ebe0f49978faa6e7e183108458fa474fa523b8f8079baf9178e43cc9831db1"
    end
    on_intel do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.7/yeet-0.2.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4aaa76cec8e8d032dfdd7b30c6de82f76987a5b14c7c3937a363c89fd7f67a09"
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
