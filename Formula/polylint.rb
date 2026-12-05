# typed: false
# frozen_string_literal: true

# Rendered from packaging/polylint.rb.tmpl in polylint/polylint by its release workflow; do not edit by hand.
class Polylint < Formula
  desc "Universal polyglot linter and formatter"
  homepage "https://github.com/polylint/polylint"
  version "0.37.1"
  license "MIT"

  bottle do
    root_url "https://github.com/polylint/polylint/releases/download/v0.37.1"
    sha256 cellar: :any_skip_relocation, arm64_linux: "3b5c6e04e4160234d3e0a7815ed036f87695e2b4d4bdcb0b0584632146fb98f7"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "2e1d2d37ec40ee8056530d249f8f04b4881d80843879b02dd6878798547b9443"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "103c456fc42bab5eba3b46a107ba29064e9b450956f3696b03fc93973f76db00"
  end

  # Homebrew validates the stable URL even on platforms excluded by requirements, so the macOS
  # archive stays at class scope. Intel macOS is not shipped (ADR 0046): `depends_on arch: :arm64`
  # refuses it with an accurate message. Check with `brew readall --os=all --arch=all polylint/tap`.
  url "https://github.com/polylint/polylint/releases/download/v0.37.1/poly-0.37.1-aarch64-apple-darwin.tar.gz"
  sha256 "37039216b2aa2037a2e6e2919067c62ad46063e22da7b123dc2893022b2adefb"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/polylint/polylint/releases/download/v0.37.1/poly-0.37.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5c880a89a330ffc8d42daf43bfe50af1813deb0a749d96fd47fce6b832afc063"
    end

    on_intel do
      url "https://github.com/polylint/polylint/releases/download/v0.37.1/poly-0.37.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fc45081c1b390e54cb2524aff77ef314518da5705ac6192234b06360db52db5d"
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
