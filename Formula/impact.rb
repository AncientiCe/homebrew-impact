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
      url "https://github.com/AncientiCe/impact-rs/releases/download/v0.12.10/impact-0.12.10-aarch64-apple-darwin.tar.gz"
      sha256 "be474dd441e7774ace36b0ce790a3120950986897ab0c4dacb78e666c618aad3"
    end

    on_intel do
      url "https://github.com/AncientiCe/impact-rs/releases/download/v0.12.10/impact-0.12.10-x86_64-apple-darwin.tar.gz"
      sha256 "19fa63a5cd7ce3070f4f02b89fc1a992670d59114ffbf5a3d496ea739f2aed47"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/AncientiCe/impact-rs/releases/download/v0.12.10/impact-0.12.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ab6a08dee2554caf940448c1a6f6a4db317dd859b4caece257d2dec89558cd30"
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
