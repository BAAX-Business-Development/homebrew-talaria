class Talaria < Formula
  desc "Build, deploy and operate Talaria apps"
  homepage "https://github.com/BAAX-Business-Development/Talaria"
  version "0.33.1"

  on_macos do
    on_arm do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.33.1/talaria-aarch64-apple-darwin"
      sha256 "5dfb15a85443a0bd2e8456e85cb23dd4c709eebc2b11da2fea0881700ddb8b32"
    end
    on_intel do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.33.1/talaria-x86_64-apple-darwin"
      sha256 "26a4129b652689743f4d6aa668d1aacc260ee3d70129ef99373c9cd358de6cf7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.33.1/talaria-aarch64-unknown-linux-musl"
      sha256 "191f385fd628aa2ae13229987bf5495fd702d6d8aa171227272ab59b68c94ff9"
    end
    on_intel do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.33.1/talaria-x86_64-unknown-linux-musl"
      sha256 "404b2094c643c93e5fa00556aed3e0194c5926687c474fb8ef4351fb6830300b"
    end
  end

  def install
    bin.install Dir["talaria-*"].first => "talaria"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/talaria version")
  end
end
