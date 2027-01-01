# typed: false
# frozen_string_literal: true

class Uncomment < Formula
  desc "Fast, AST-accurate comment removal and tag-comment linting built on tree-sitter"
  homepage "https://github.com/polylint/uncomment"
  version "3.13.0"
  license "MIT"

  bottle do
    root_url "https://github.com/polylint/uncomment/releases/download/v3.13.0"
    sha256 cellar: :any_skip_relocation, arm64_linux: "69ee54d165f4573da31a7343a56d8c92d65ca59e9bd8c892973393066906d83b"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "f1325953b53479abcc1a1e8945769705a0568aa35094e6fe3d402403b502ece9"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "2c051bedd4e06facb74a9edce570ec9671eeacb0bad9b3dee83890eb88abe110"
  end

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
