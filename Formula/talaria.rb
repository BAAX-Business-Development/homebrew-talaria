class Talaria < Formula
  desc "Build, deploy and operate Talaria apps"
  homepage "https://github.com/BAAX-Business-Development/Talaria"
  version "0.36.1"

  on_macos do
    on_arm do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.36.1/talaria-aarch64-apple-darwin"
      sha256 "7f34fa4b82733e604da51e204e25a2b5eb5e855a92a0921d5090b242d3ff83cd"
    end
    on_intel do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.36.1/talaria-x86_64-apple-darwin"
      sha256 "25ff42511e49f273111f00110a2123ba6f4b5a9423170c61d3c6957530b69eb4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.36.1/talaria-aarch64-unknown-linux-musl"
      sha256 "606f09640c86ffefa97bb2b984ba6371345453e9bf23b5f86b05c0c4bcdcd3cc"
    end
    on_intel do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.36.1/talaria-x86_64-unknown-linux-musl"
      sha256 "59ce2f147baf0ed2804d1a17eb6fbd27c2e6dadf28137184f64286bcfab8f1eb"
    end
  end

  def install
    bin.install Dir["talaria-*"].first => "talaria"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/talaria version")
  end
end
