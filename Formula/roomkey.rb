class Roomkey < Formula
  desc "Automatic workspace management for AI coding agents"
  homepage "https://github.com/rehearsal-labs/roomkey"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/rehearsal-labs/roomkey/releases/download/v0.1.0/roomkey-darwin-arm64.tar.gz"
      sha256 "1202ac574bd09a23cbbcbe5b0a31434cb6c261b58035e343ed8773a7fe824ba1"
    end
    on_intel do
      url "https://github.com/rehearsal-labs/roomkey/releases/download/v0.1.0/roomkey-darwin-x64.tar.gz"
      sha256 "1d29147cc31f0699a2ed1e882b3ce0d0dc79afdb8d98612d3c863e3fa6277ec1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rehearsal-labs/roomkey/releases/download/v0.1.0/roomkey-linux-arm64.tar.gz"
      sha256 "21b8d761ff0219c254ee1289ca427541eb54ac8e8e4affd8237476dd4f7f0b80"
    end
    on_intel do
      url "https://github.com/rehearsal-labs/roomkey/releases/download/v0.1.0/roomkey-linux-x64.tar.gz"
      sha256 "b8da8f43cf6fdc97a5178ab3151eaa5e88b0b883810b1042e71cd7cdba4aed2f"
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
      assert_match "No temporary workspaces", shell_output("#{bin}/roomkey list")
      system bin/"roomkey", "uninstall"
    end
  end
end
