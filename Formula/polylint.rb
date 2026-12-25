# typed: false
# frozen_string_literal: true

# Rendered from packaging/polylint.rb.tmpl in polylint/polylint by its release workflow; do not edit by hand.
class Polylint < Formula
  desc "Universal polyglot linter and formatter"
  homepage "https://github.com/polylint/polylint"
  version "0.40.0"
  license "MIT"

  bottle do
    root_url "https://github.com/polylint/polylint/releases/download/v0.40.0"
    sha256 cellar: :any_skip_relocation, arm64_linux: "37a8b2a4e58ec0249b6705b792a53fe0b186fba5d9be82834ce25383d7fa90c2"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "5e74a31f69e407e2144cb918750bfa6afa68c93ed7d73d8a1f4f3bae8e6b70db"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "1c5816ffd01339107bf1de7de2c13f73b5f64d63321e251b9a7fd5b36acdcefa"
  end

  # Homebrew validates the stable URL even on platforms excluded by requirements, so the macOS
  # archive stays at class scope. Intel macOS is not shipped (ADR 0046): `depends_on arch: :arm64`
  # refuses it with an accurate message. Check with `brew readall --os=all --arch=all polylint/tap`.
  url "https://github.com/polylint/polylint/releases/download/v0.40.0/poly-0.40.0-aarch64-apple-darwin.tar.gz"
  sha256 "ff491803ccc9c9fe8a0075036c47f7b831cfe5fddc66ca92053f09f4b7cfbbb7"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/polylint/polylint/releases/download/v0.40.0/poly-0.40.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "19ef795013307d39c01ee4a8b647a91c5401ba613c601bf2ccb806a01a53c799"
    end

    on_intel do
      url "https://github.com/polylint/polylint/releases/download/v0.40.0/poly-0.40.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5f499534e740351b9bfbf93c59b8cfee163f04b355cd34a82726021633bf8f70"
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
