class Talaria < Formula
  desc "Build, deploy and operate Talaria apps"
  homepage "https://github.com/BAAX-Business-Development/Talaria"
  version "0.35.0"

  on_macos do
    on_arm do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.35.0/talaria-aarch64-apple-darwin"
      sha256 "3ff7a0a62966cec0fb60640e6ad2f6e6a489add46658fb3cc2a0b84c91917cb3"
    end
    on_intel do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.35.0/talaria-x86_64-apple-darwin"
      sha256 "4866092bd48b24d93b3868bcde9eea86f05947635bc9a3e76d9ed6444db679e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.35.0/talaria-aarch64-unknown-linux-musl"
      sha256 "d9cec09f5c410377d50a90257ef8cf6c0cd9a91132f57e497d345cb6432b6b65"
    end
    on_intel do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.35.0/talaria-x86_64-unknown-linux-musl"
      sha256 "63dae6275c7d3cf883fc66b7199d9fdde7557de3dc433416402a0b9754105fa8"
    end
  end

  def install
    bin.install Dir["talaria-*"].first => "talaria"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/talaria version")
  end
end
