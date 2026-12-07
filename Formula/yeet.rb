class Yeet < Formula
  desc "Native multiplatform agent CLI/TUI with a built-in Remote web UI"
  homepage "https://github.com/kyooni18/Yeet"
  version "0.2.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.3/yeet-0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "4783cd20a9e1517a47b38239bfc6349d0c9e084042354098bcbe6572b70b6ecf"
    end
    on_intel do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.3/yeet-0.2.3-x86_64-apple-darwin.tar.gz"
      sha256 "5cc62f9b8694d676e36eb73149220f2c681ac918a9501bd710330eb06ba1d1f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.3/yeet-0.2.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "47586c0df6af74616045d9e6e1c9b699f4e1b05d838d490d958c309e3bf5b7a2"
    end
    on_intel do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.3/yeet-0.2.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9626129e8382607244c983d7f41b3407c034fef7429631c6b73d7e919d94faf2"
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
