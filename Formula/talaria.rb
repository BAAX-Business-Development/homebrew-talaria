class Talaria < Formula
  desc "Build, deploy and operate Talaria apps"
  homepage "https://github.com/BAAX-Business-Development/Talaria"
  version "0.30.2"

  on_macos do
    on_arm do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.30.2/talaria-aarch64-apple-darwin"
      sha256 "9a397153cc669c164dc738c1e12bd90008dc5e2f5abd9c286645847341e22e85"
    end
    on_intel do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.30.2/talaria-x86_64-apple-darwin"
      sha256 "701d9955e9c5c7f8af22ff7a5916f999d1ab373b8c9b962bfd7e84152f48b268"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.30.2/talaria-aarch64-unknown-linux-musl"
      sha256 "b3acea69251937c450fa0cd8772fcfa8392062f718e475576978fc5a5f2f5277"
    end
    on_intel do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.30.2/talaria-x86_64-unknown-linux-musl"
      sha256 "70e26261ad89817d21340a7ec5ca7ca83ccecf039ba574014be588ace931544e"
    end
  end

  def install
    bin.install Dir["talaria-*"].first => "talaria"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/talaria version")
  end
end
