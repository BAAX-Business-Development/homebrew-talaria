class Talaria < Formula
  desc "Build, deploy and operate Talaria apps"
  homepage "https://github.com/BAAX-Business-Development/Talaria"
  version "0.32.0"

  on_macos do
    on_arm do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.32.0/talaria-aarch64-apple-darwin"
      sha256 "5ae143dd55e8e9e9735fedd99e1ab686551b89614a3dde494b8c795c14eeb87d"
    end
    on_intel do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.32.0/talaria-x86_64-apple-darwin"
      sha256 "0fb36ac7cff5f3d2061f6a159f9ebd87311707beac3cf96ba651bf315aaa8af1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.32.0/talaria-aarch64-unknown-linux-musl"
      sha256 "baff98fe29915a03d05208993de395bef0ec1d542acce51164491cfea0cef945"
    end
    on_intel do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.32.0/talaria-x86_64-unknown-linux-musl"
      sha256 "2e5819bdaf9a83e63d27c4f01266ae1ec5fc38596768c68ff056e8c821e4cb44"
    end
  end

  def install
    bin.install Dir["talaria-*"].first => "talaria"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/talaria version")
  end
end
