# typed: strict
# frozen_string_literal: true

# Makes System One decision models pleasant to use from the command-line.
class Rone < Formula
  desc "Makes System One decision models pleasant to use from the command-line"
  homepage "https://github.com/oteissonniere/rone"
  version "0.6.8"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "d3f7ef4bc310b8491105f9ba3d72f989bba554f734f26ee607f190a9d7c1a0ce"
  else
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-x86_64-apple-darwin.tar.gz"
    sha256 "a98241d75a0d6e66fb9c990bf91dc6c2413d6653fea851e600a2c327f780f3d3"
  end

  bottle do
    root_url "https://ghcr.io/v2/oteissonniere/rone"
    sha256 arm64_sequoia: "63a6a93ddd0568f443d1a62fb1a62b5d41617eaba409e4193e343dd90caf192e"
    sha256 arm64_tahoe:   "97653abfce1c5fba7729210518b29fda6873020b4b54722a958ed11ef92533de"
  end

  def install
    bin.install "rone"
    bin.install "presets"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rone --version")
  end
end
