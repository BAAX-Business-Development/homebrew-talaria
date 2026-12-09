class Talaria < Formula
  desc "Build, deploy and operate Talaria apps"
  homepage "https://github.com/BAAX-Business-Development/Talaria"
  version "0.34.0"

  on_macos do
    on_arm do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.34.0/talaria-aarch64-apple-darwin"
      sha256 "71fa0530a7d8d107bc905df57006333ebcf08c93e93652173281429b79c61fd7"
    end
    on_intel do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.34.0/talaria-x86_64-apple-darwin"
      sha256 "2580d1f0fb32177edc436301eef3932ccacfb7d2c21a4495b5d1fae696973331"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.34.0/talaria-aarch64-unknown-linux-musl"
      sha256 "5dc0bf8679f817d3fed31d71daff03b29807e751a09807f42da4b949a7d6c0ae"
    end
    on_intel do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.34.0/talaria-x86_64-unknown-linux-musl"
      sha256 "db1ae857d65d07fbfe060f39a21ac523066649139a65d0ed8402e8381733ce1a"
    end
  end

  def install
    bin.install Dir["talaria-*"].first => "talaria"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/talaria version")
  end
end
