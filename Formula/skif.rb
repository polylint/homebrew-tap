# typed: false
# frozen_string_literal: true

# Rendered from scripts/publish/skif.rb.tmpl in polylint/skif by its release workflow; do not edit by hand.
class Skif < Formula
  desc "Fast dependency linter for JavaScript and TypeScript monorepos"
  homepage "https://github.com/polylint/skif"
  version "0.9.3"
  license "MIT"

  bottle do
    root_url "https://github.com/polylint/skif/releases/download/v0.9.3"
    sha256 cellar: :any_skip_relocation, arm64_linux: "9a682221467727fcdb292859d25c64433df085f43391aea8b34e1ffd44be64fd"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "79c9c5570d67b18ba47a33864d23b17b8b9dcc1fea2fe50668abba2659f58538"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "b841c9426bf3520bf6dd881249af82950d8230ab92911058234eb31bce8bc533"
  end

  on_macos do
    on_arm do
      url "https://github.com/polylint/skif/releases/download/v0.9.3/skif-aarch64-apple-darwin.tar.gz"
      sha256 "cda2ca24deb1c9d8ca705db85f47cc60f241c646b377b99e41149251dac3f01f"
    end

    on_intel do
      url "https://github.com/polylint/skif/releases/download/v0.9.3/skif-x86_64-apple-darwin.tar.gz"
      sha256 "caa5784dd2b558206ad9701b288be1a85095c3bdeb2c377e5bac611cd7765559"
    end
  end

  on_linux do
    # The glibc archives need glibc 2.34 (SKIF_GLIBC_FLOOR in scripts/lib/libc.sh); older systems get the static
    # musl archives. Homebrew can evaluate Linux formulae while running on macOS.
    glibc_ok = OS.linux? && OS::Linux::Glibc.system_version >= Version.new("2.34")
    on_arm do
      if glibc_ok
        url "https://github.com/polylint/skif/releases/download/v0.9.3/skif-aarch64-unknown-linux-gnu.tar.gz"
        sha256 "836a592b11a762a17032f78af3ed69b6ec80fc400cc1cb552c79abefae73cc75"
      else
        url "https://github.com/polylint/skif/releases/download/v0.9.3/skif-aarch64-unknown-linux-musl.tar.gz"
        sha256 "6ce4d39ebb14127f482cddb542f60a9a97ce0560876e32a85c26ad94ae5a1158"
      end
    end

    on_intel do
      if glibc_ok
        url "https://github.com/polylint/skif/releases/download/v0.9.3/skif-x86_64-unknown-linux-gnu.tar.gz"
        sha256 "9afb569a69a348a461033a887d79273c2187e90914e9ac98cbc5180eac7de6bf"
      else
        url "https://github.com/polylint/skif/releases/download/v0.9.3/skif-x86_64-unknown-linux-musl.tar.gz"
        sha256 "81e4da79bf1de92ece00eb81cfd137f8ca0bb5873d423330e4aa7df6c7eefa19"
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
