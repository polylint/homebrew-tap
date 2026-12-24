# typed: false
# frozen_string_literal: true

# Rendered from packaging/polylint.rb.tmpl in polylint/polylint by its release workflow; do not edit by hand.
class Polylint < Formula
  desc "Universal polyglot linter and formatter"
  homepage "https://github.com/polylint/polylint"
  version "0.39.0"
  license "MIT"

  bottle do
    root_url "https://github.com/polylint/polylint/releases/download/v0.39.0"
    sha256 cellar: :any_skip_relocation, arm64_linux: "cadd066133c2829f20ec0485870ea495cbd206f1c3fb0b6ba62733b74e9f7c1a"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "e0798191e4e12368ce9ea6b083466a173bce632e540e4370138170c87ddc0f47"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "7ba603d8babbcf94ef060bd6580c23271c4d5560ea6e67f8ca1d821e07c94220"
  end

  # Homebrew validates the stable URL even on platforms excluded by requirements, so the macOS
  # archive stays at class scope. Intel macOS is not shipped (ADR 0046): `depends_on arch: :arm64`
  # refuses it with an accurate message. Check with `brew readall --os=all --arch=all polylint/tap`.
  url "https://github.com/polylint/polylint/releases/download/v0.39.0/poly-0.39.0-aarch64-apple-darwin.tar.gz"
  sha256 "306e642feb721192ab1ae54050ae4a67233d10cd4023f1ab355cf3f923331a07"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/polylint/polylint/releases/download/v0.39.0/poly-0.39.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "250edec67401707eb08d861b1a226c4c706019df2b247e440705e1851c3c4a74"
    end

    on_intel do
      url "https://github.com/polylint/polylint/releases/download/v0.39.0/poly-0.39.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4641a20333ffa861f434fea93255e2f7b8c6a91802b64155933283d559e44ee0"
    end
  end

  def install
    bin.install("poly")
    # polylint is an alias for the same executable, not a second binary. The
    # tool is published as polylint on PyPI and @polylint/polylint on npm (the
    # unscoped poly name is taken on both registries), so someone who installed
    # it under that name will reasonably type polylint.
    bin.install_symlink(bin / "poly" => "polylint")
  end

  test do
    # Assert the whole version line, not just the number: the bare version
    # substring matched even when the build id was missing, which is how an
    # unknown-channel build once shipped unnoticed. The release archives are
    # stamped with POLY_BUILD_ID by publish.yaml.
    assert_match(
      "poly #{version} (release build v#{version}, release)",
      shell_output("#{bin}/poly --version")
    )
    # The alias is part of the shipped surface, so prove it resolves to the same
    # binary rather than trusting install_symlink to have run.
    assert_match(
      "poly #{version} (release build v#{version}, release)",
      shell_output("#{bin}/polylint --version")
    )
  end
end
