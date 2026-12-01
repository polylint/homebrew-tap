# typed: false
# frozen_string_literal: true

# Rendered by xberg-io/actions/publish-homebrew-source-formulas from scripts/publish/adrlint.rb.tmpl
# in polylint/adrlint; the bottle block is merged in afterwards. Do not edit by hand.
class Adrlint < Formula
  desc "Lint and format MADR architecture decision records"
  homepage "https://github.com/polylint/adrlint"
  version "0.5.3"
  license "MIT"

  bottle do
    root_url "https://github.com/polylint/adrlint/releases/download/v0.5.3"
    sha256 cellar: :any_skip_relocation, arm64_linux: "f9859deb1629e3765eb282a6b2e9ed71b6afc3ca7b94d9e75e260318f47680e5"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "2f5b530dee4d61c8cf4998117a26960036b23e01eacbfa70fa46559996e773ac"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "3d21c2176f608004e9f4bcfeb95a7bac742092e2d5e74c8ab9c42414640531c2"
  end

  on_macos do
    on_arm do
      url "https://github.com/polylint/adrlint/releases/download/v#{version}/adrlint-aarch64-apple-darwin.tar.gz"
      sha256 "ba28ef55d35abe9524e81c517202530119846124f6bb3009a39651acfa4902d6"
    end

    on_intel do
      url "https://github.com/polylint/adrlint/releases/download/v#{version}/adrlint-x86_64-apple-darwin.tar.gz"
      sha256 "048fd11e30375c3ac64da0d6faf8c093bc7a62ba13c4c8ade87f3344bd72d052"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/polylint/adrlint/releases/download/v#{version}/adrlint-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e8b6d53d09c41eb304467f509dfcea798381b2a1e7be099156549ac85dab1821"
    end

    on_intel do
      url "https://github.com/polylint/adrlint/releases/download/v#{version}/adrlint-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "64a1e8d33eb060c0a426f54586d5f34ecd16c1b78e5bfe39dcce91862e82ea4f"
    end
  end

  def install
    bin.install "adrlint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/adrlint --version")
  end
end
