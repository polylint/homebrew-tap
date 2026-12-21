# typed: false
# frozen_string_literal: true

# Rendered by xberg-io/actions/publish-homebrew-source-formulas from scripts/publish/adrlint.rb.tmpl
# in polylint/adrlint; the bottle block is merged in afterwards. Do not edit by hand.
class Adrlint < Formula
  desc "Lint and format MADR architecture decision records"
  homepage "https://github.com/polylint/adrlint"
  version "0.5.5"
  license "MIT"

  bottle do
    root_url "https://github.com/polylint/adrlint/releases/download/v0.5.5"
    sha256 cellar: :any_skip_relocation, arm64_linux: "ec2ac888320f8eea1a225e0f25597310844be0e552f3931ecc07e1f6b1d47d07"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "1a2cf5458f75659fb9743f1dce902a78f7db8e6361026ca9faab5a4a94ded53d"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "712b1c7c64fb4d8147ac26ba684559a2adde6b6a55d7aa3686ba892436f0201c"
  end

  on_macos do
    on_arm do
      url "https://github.com/polylint/adrlint/releases/download/v#{version}/adrlint-aarch64-apple-darwin.tar.gz"
      sha256 "ae71591a7ccb38760bbc7ddf60e66e526314bd6fe4da15f1b5a44e20e602b474"
    end

    on_intel do
      url "https://github.com/polylint/adrlint/releases/download/v#{version}/adrlint-x86_64-apple-darwin.tar.gz"
      sha256 "f08f3274196ed728f2c2996149821b1889788f9a920e250e9d94bf080c24a5cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/polylint/adrlint/releases/download/v#{version}/adrlint-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f9b2a04fdf129f11e689353c9d6012169873c7bdfc21c9fd00884261a305fbeb"
    end

    on_intel do
      url "https://github.com/polylint/adrlint/releases/download/v#{version}/adrlint-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "68118ffb15a2557784d3ed90c282b6e8d5e47d71cd8b101909f07530f6f2572d"
    end
  end

  def install
    bin.install "adrlint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/adrlint --version")
  end
end
