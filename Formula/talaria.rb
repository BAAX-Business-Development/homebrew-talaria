class Talaria < Formula
  desc "Build, deploy and operate Talaria apps"
  homepage "https://github.com/BAAX-Business-Development/Talaria"
  version "0.31.1"

  on_macos do
    on_arm do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.31.1/talaria-aarch64-apple-darwin"
      sha256 "87e68bae3d052f5b0580af511994c9acf758843db732cc766fc3090b059c9fb8"
    end
    on_intel do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.31.1/talaria-x86_64-apple-darwin"
      sha256 "47e0a6a9d4a5622664443a6b270340a61816e6b1e4456be26e980e496cf39313"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.31.1/talaria-aarch64-unknown-linux-musl"
      sha256 "7d3c9b26f4eb1ee8bdbb5a63c8f9c1ce0f91803c995914821a3e7afefa99623b"
    end
    on_intel do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.31.1/talaria-x86_64-unknown-linux-musl"
      sha256 "b6a5c29d8f69a6c358140df698634fc277df008dcd5d384a10895beb993bba19"
    end
  end

  def install
    bin.install Dir["talaria-*"].first => "talaria"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/talaria version")
  end
end
