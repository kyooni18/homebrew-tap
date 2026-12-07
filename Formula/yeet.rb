class Yeet < Formula
  desc "Native multiplatform agent CLI/TUI with a built-in Remote web UI"
  homepage "https://github.com/kyooni18/Yeet"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.1/yeet-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "3940c8193cd7c0ee95e4ceb249939b525eb2a4e24a0709ecbe292c29cb256d73"
    end
    on_intel do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.1/yeet-0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "9a3706f5d7f30aebb0eac9ef08ab5f91d4e916cf24cc8c266f8cf6d2b96861c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.1/yeet-0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fc37eacc67488e019ca2510c8fc2cfc4d87e0cc00de5ff8315c6cf5f970cd8eb"
    end
    on_intel do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.1/yeet-0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3d127f6d5c269553f9ea2e89026f1de9e9bad72c55c656e7b299ab02d5dae834"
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
