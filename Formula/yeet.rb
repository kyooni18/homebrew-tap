class Yeet < Formula
  desc "Native multiplatform agent CLI/TUI with a built-in Remote web UI"
  homepage "https://github.com/kyooni18/Yeet"
  version "0.2.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.4/yeet-0.2.4-aarch64-apple-darwin.tar.gz"
      sha256 "58da33a2baae7198ae1b35c30c62e3db96fc8ca3dd24808467f96505108762a6"
    end
    on_intel do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.4/yeet-0.2.4-x86_64-apple-darwin.tar.gz"
      sha256 "512a66accf36b2c0480b14180df965226c31ebfe7061798f6555501876d83a5e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.4/yeet-0.2.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "43a903cc68585db0a6895575335327f95ecaa119883bce10339dbc1171c684a9"
    end
    on_intel do
      url "https://github.com/kyooni18/Yeet/releases/download/v0.2.4/yeet-0.2.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3479014784841cb473eb85715b25f596c72bc9a75ac883d19e64362985c4b5ad"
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
