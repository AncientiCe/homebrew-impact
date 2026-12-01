class Impact < Formula
  desc "Deterministic blast-radius CLI for code changes"
  homepage "https://github.com/AncientiCe/impact-rs"
  license "MIT"

  # Placeholder until the first tagged release (v0.1.0) runs .github/workflows/release.yml
  # in impact-rs, which chains into update-homebrew.yml to open a PR here with the real
  # per-platform URLs and sha256 checksums. `brew install` will fail with a checksum
  # mismatch until that PR merges — expected for a pre-release tap.

  on_macos do
    on_arm do
      url "https://github.com/AncientiCe/impact-rs/releases/download/v0.12.9/impact-0.12.9-aarch64-apple-darwin.tar.gz"
      sha256 "10d7daceb2a13fc47b5f457a9e718e697f328ad008030193168a71a949515a51"
    end

    on_intel do
      url "https://github.com/AncientiCe/impact-rs/releases/download/v0.12.9/impact-0.12.9-x86_64-apple-darwin.tar.gz"
      sha256 "34696b7a0e2785a853c470b1df17e9fbcb52e7a9d2967d9308ceb40923bc4d18"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/AncientiCe/impact-rs/releases/download/v0.12.9/impact-0.12.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "292216b95c910f08e3fd80c2ec65fbf464bde3df799887d45bb0cf32b75451d3"
    end
  end

  def install
    # Homebrew auto-extracts and may strip a single top-level directory.
    if File.exist?("impact")
      bin.install "impact"
    else
      cd Dir["impact-*"].first do
        bin.install "impact"
      end
    end
  end

  def caveats
    <<~EOS
      impact has been installed successfully.

      Index a project, then query the blast radius of a file:
        impact index <project>
        impact query <file>

      Register the MCP server for an agent:
        claude mcp add impact -- impact mcp

      For more information: https://github.com/AncientiCe/impact-rs
    EOS
  end

  test do
    assert_match "impact #{version}", shell_output("#{bin}/impact --version")
  end
end
