# typed: strict
# frozen_string_literal: true

# Makes System One decision models pleasant to use from the command-line.
class Rone < Formula
  desc "Makes System One decision models pleasant to use from the command-line"
  homepage "https://github.com/oteissonniere/rone"
  version "0.4.2"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "66b23c42a355d12aad5d0048ba35e87194b7e35d25cbe032c1ffe4ea5e4e67af"
  else
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-x86_64-apple-darwin.tar.gz"
    sha256 "bbe3b94fc66b6a72ef56338f7b45c5d676adda3bd4108f6134b130ae555ecbb3"
  end

  bottle do
    root_url "https://ghcr.io/v2/oteissonniere/rone"
    sha256 arm64_sequoia: "7b92777b7c1ff8d5920ca56bb9222a2b96d09f9aa67fefa527bf2c068c372060"
    sha256 arm64_tahoe:   "a2e5f7d9315147c8ac62e6e551a3de37f339903104ea32ada810f793f2c627c4"
  end

  def install
    bin.install "rone"
    bin.install "presets"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rone --version")
  end
end
