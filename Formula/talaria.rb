class Talaria < Formula
  desc "Build, deploy and operate Talaria apps"
  homepage "https://github.com/BAAX-Business-Development/Talaria"
  version "0.30.1"

  on_macos do
    on_arm do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.30.1/talaria-aarch64-apple-darwin"
      sha256 "bfc9cedca62f79b10fe7ee021f858a71479ecb1aea8d1c55b7ed5c3f440514ec"
    end
    on_intel do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.30.1/talaria-x86_64-apple-darwin"
      sha256 "468ff29b46b31deb660985b8887ef986251082dad79433c6c529f9464aa27250"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.30.1/talaria-aarch64-unknown-linux-musl"
      sha256 "b9753f72b6e0634d0dd87ffff3b2736c964ddc4c61f70fe2d44361c94bd2093e"
    end
    on_intel do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.30.1/talaria-x86_64-unknown-linux-musl"
      sha256 "b96385d0675318d48e05da2fac3072ad71450c67e74414bb75ffa8694d583b21"
    end
  end

  def install
    bin.install Dir["talaria-*"].first => "talaria"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/talaria version")
  end
end
