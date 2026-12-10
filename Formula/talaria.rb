class Talaria < Formula
  desc "Build, deploy and operate Talaria apps"
  homepage "https://github.com/BAAX-Business-Development/Talaria"
  version "0.36.0"

  on_macos do
    on_arm do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.36.0/talaria-aarch64-apple-darwin"
      sha256 "7b08ed4cc6c81819418e8c09a310f4dc63ac8a1add30e122c52f8f2f346b7af1"
    end
    on_intel do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.36.0/talaria-x86_64-apple-darwin"
      sha256 "b9244f8e1c20cfa3af25f402ee7d197d56dfd1e2ebf3ad212a4dfbdb99cd4734"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.36.0/talaria-aarch64-unknown-linux-musl"
      sha256 "45a9da24b1d141d6714ea3b50440df7e14067ac9efc67da4c6465677e6768ba5"
    end
    on_intel do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.36.0/talaria-x86_64-unknown-linux-musl"
      sha256 "24e447350ac0c6ee6707283456809a0ef796f2020b9569d4f2696ab839c8d60e"
    end
  end

  def install
    bin.install Dir["talaria-*"].first => "talaria"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/talaria version")
  end
end
