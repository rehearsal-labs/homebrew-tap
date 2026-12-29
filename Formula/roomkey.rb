class Roomkey < Formula
  desc "Automatic workspace management for AI coding agents"
  homepage "https://github.com/rehearsal-labs/roomkey"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/rehearsal-labs/roomkey/releases/download/v0.2.0/roomkey-darwin-arm64.tar.gz"
      sha256 "d3f1a6b451abde39ca54b698f7da2e522741ccf0a32c6a50592a3157ab24e5dd"
    end
    on_intel do
      url "https://github.com/rehearsal-labs/roomkey/releases/download/v0.2.0/roomkey-darwin-x64.tar.gz"
      sha256 "6e318d72bb93cac3b39e16207680ac156cf2cdead30e6c9de3c017023772ed3f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rehearsal-labs/roomkey/releases/download/v0.2.0/roomkey-linux-arm64.tar.gz"
      sha256 "238582d6fde9cba95f91c16064dffc128c2ef5eff139df4f4707176b787e7db4"
    end
    on_intel do
      url "https://github.com/rehearsal-labs/roomkey/releases/download/v0.2.0/roomkey-linux-x64.tar.gz"
      sha256 "1aecddbdc38050cdfd0589946f288c0849c819582c26eaf0f77efaa4382beef0"
    end
  end

  def install
    bin.install "roomkey"
  end

  test do
    assert_match "roomkey #{version}", shell_output("#{bin}/roomkey --version")
    mkdir "project" do
      system "git", "init", "-q", "-b", "main"
      system "git", "-c", "user.name=Fixture", "-c", "user.email=fixture@example.invalid",
             "commit", "--no-gpg-sign", "--allow-empty", "-qm", "Initial commit"
      system bin/"roomkey", "init"
      assert_match "No linked worktrees.", shell_output("#{bin}/roomkey list")
      system bin/"roomkey", "uninstall"
    end
  end
end
