# typed: false
# frozen_string_literal: true

# Rendered from scripts/publish/skif.rb.tmpl in polylint/skif by its release workflow; do not edit by hand.
class Skif < Formula
  desc "Fast dependency linter for JavaScript and TypeScript monorepos"
  homepage "https://github.com/polylint/skif"
  version "0.9.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/polylint/skif/releases/download/v0.9.4/skif-aarch64-apple-darwin.tar.gz"
      sha256 "a2a3d3e22c46df4bf7d89e38355dc3d83623e2bde4e2ce53f4a4cd47ccea09a4"
    end

    on_intel do
      url "https://github.com/polylint/skif/releases/download/v0.9.4/skif-x86_64-apple-darwin.tar.gz"
      sha256 "6181b69850fa80acea96062e603411841c91f15746aa106557fffbf34d3684ff"
    end
  end

  on_linux do
    # The glibc archives need glibc 2.34 (SKIF_GLIBC_FLOOR in scripts/lib/libc.sh); older systems get the static
    # musl archives. Homebrew can evaluate Linux formulae while running on macOS.
    glibc_ok = OS.linux? && OS::Linux::Glibc.system_version >= Version.new("2.34")
    on_arm do
      if glibc_ok
        url "https://github.com/polylint/skif/releases/download/v0.9.4/skif-aarch64-unknown-linux-gnu.tar.gz"
        sha256 "b6e562d598cf5cb841e97275f4f5c20c1edf3be35b6d1473f7a12fb341196b82"
      else
        url "https://github.com/polylint/skif/releases/download/v0.9.4/skif-aarch64-unknown-linux-musl.tar.gz"
        sha256 "ac5bade5da88a093a4b574fc1eb7a6e3a0848e7cc6be7b927f1bbafcfceead15"
      end
    end

    on_intel do
      if glibc_ok
        url "https://github.com/polylint/skif/releases/download/v0.9.4/skif-x86_64-unknown-linux-gnu.tar.gz"
        sha256 "f2a9f453788232576510c845f79dfd51215a0c9d271d12dc32c107a5e6b3e3c6"
      else
        url "https://github.com/polylint/skif/releases/download/v0.9.4/skif-x86_64-unknown-linux-musl.tar.gz"
        sha256 "c93ab7ee4d38f404af8e8fcd6bf1cddc4d5d24481428e5f8187afd9bdcdc5775"
      end
    end
  end

  # The Linux bottles are built on runners with a recent glibc, so they carry the glibc archive. Below the floor the
  # bottle is skipped and the formula installs the musl archive selected above.
  pour_bottle? do
    reason "The Linux bottle carries the glibc build of skif, which needs glibc 2.34 or newer."
    satisfy { !OS.linux? || OS::Linux::Glibc.system_version >= Version.new("2.34") }
  end

  def install
    bin.install "skif"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skif --version")
  end
end
