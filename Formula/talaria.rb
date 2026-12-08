class Talaria < Formula
  desc "Build, deploy and operate Talaria apps"
  homepage "https://github.com/BAAX-Business-Development/Talaria"
  version "0.31.0"

  on_macos do
    on_arm do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.31.0/talaria-aarch64-apple-darwin"
      sha256 "ee588dd03f490f07bdca37d9df5bb0a439c83883fff3bab7fa482ccf30f6b353"
    end
    on_intel do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.31.0/talaria-x86_64-apple-darwin"
      sha256 "729b532e483122f4c1348a3fdf73e812adfad4e79491efc0a0f0f121d65974fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.31.0/talaria-aarch64-unknown-linux-musl"
      sha256 "0f656b4610b03f3ff4020bb8f9abd7d472aecb00d07f767d9673fec9b86e90f2"
    end
    on_intel do
      url "https://github.com/BAAX-Business-Development/homebrew-talaria/releases/download/v0.31.0/talaria-x86_64-unknown-linux-musl"
      sha256 "d37cb5c8b5d2d1092449db7ef7ee73624ae98e8e45cd38c4e386c8c41adb95f9"
    end
  end

  def install
    bin.install Dir["talaria-*"].first => "talaria"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/talaria version")
  end
end
