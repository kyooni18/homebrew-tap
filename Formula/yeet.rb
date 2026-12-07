class Yeet < Formula
  desc "Native multiplatform agent CLI/TUI with a built-in Remote web UI"
  homepage "https://github.com/kyooni18/Yeet"
  version "0.2.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.6/yeet-0.2.6-aarch64-apple-darwin.tar.gz"
      sha256 "ab051c1777b01b9bd5c6c4d226e80bd4dbecf16b6aaaf2e36cfc433cf4033d75"
    end
    on_intel do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.6/yeet-0.2.6-x86_64-apple-darwin.tar.gz"
      sha256 "bdcd4e026991b3d840240e5db875fda8ec33379d053da1e232ef36d051dfede6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.6/yeet-0.2.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8eb808a35c41b655099cf8bb5c3ae9f4d5f66e5d617d87d19905a68432a856a3"
    end
    on_intel do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.6/yeet-0.2.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8de407ef2fa0ec783cacf8c84e55e7f36febda216c21cb9a9d85de4fd215263b"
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
