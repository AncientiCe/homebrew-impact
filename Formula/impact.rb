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
      url "https://github.com/AncientiCe/impact-rs/releases/download/v0.15.0/impact-0.15.0-aarch64-apple-darwin.tar.gz"
      sha256 "3ddb8937e6c02d79e0a6a99855ad284ba73e9174207a7dc14af8ec5dcac4adaa"
    end

    on_intel do
      url "https://github.com/AncientiCe/impact-rs/releases/download/v0.15.0/impact-0.15.0-x86_64-apple-darwin.tar.gz"
      sha256 "094be78d71e088a9d524c01f73d03ebad7e4caba57aa2a5f3f25988c2be9b6e0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/AncientiCe/impact-rs/releases/download/v0.15.0/impact-0.15.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "053ea4260eb4af563a793f4c901dd83a96574296814ba93fae141c10f8e9759e"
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
