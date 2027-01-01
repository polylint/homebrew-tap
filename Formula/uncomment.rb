# typed: false
# frozen_string_literal: true

class Uncomment < Formula
  desc "Fast, AST-accurate comment removal and tag-comment linting built on tree-sitter"
  homepage "https://github.com/polylint/uncomment"
  version "3.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/polylint/uncomment/releases/download/v#{version}/uncomment-aarch64-apple-darwin.tar.gz"
      sha256 "3742e2d0f2c8553d4033f340dc2b8efaa59fd85bc3ddf7484efcf9a5e7ad64da"
    end

    on_intel do
      url "https://github.com/polylint/uncomment/releases/download/v#{version}/uncomment-x86_64-apple-darwin.tar.gz"
      sha256 "d1bc5ecea980f1b244465b1a9316e7655116ca97fbbff10d983660c73a1e71c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/polylint/uncomment/releases/download/v#{version}/uncomment-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e6953af888a0e285320ffc8f40765c62208e20e5da231d56508d27c84408fe1e"
    end

    on_intel do
      url "https://github.com/polylint/uncomment/releases/download/v#{version}/uncomment-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7b98dfe8eaca85ab2bef1657ffddcbe5525583826b087cb0f78fe9011c58cc52"
    end
  end

  def install
    bin.install "uncomment"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/uncomment --version")
  end
end
