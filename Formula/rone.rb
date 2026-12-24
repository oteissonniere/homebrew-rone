# typed: strict
# frozen_string_literal: true

# Makes System One decision models pleasant to use from the command-line.
class Rone < Formula
  desc "Makes System One decision models pleasant to use from the command-line"
  homepage "https://github.com/oteissonniere/rone"
  version "0.7.1"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "e3f56b54d2a0be7c8ef7c9d670c983789c23eda29ed3442da8e6a3c6012b84cc"
  else
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-x86_64-apple-darwin.tar.gz"
    sha256 "7512d105322400d85c31ab97866b604ab0f84ca035dd416ce4aa9d2b81a0d3c1"
  end

  bottle do
    root_url "https://ghcr.io/v2/oteissonniere/rone"
    sha256 arm64_sequoia: "d403ad66f4645523931c0c37dac945dce3f365e831cd82cb7a29d33826526577"
    sha256 arm64_tahoe:   "aa473981312e13de4f245ebcd6fe251de40e529d242d1cf665c315f4c984933e"
  end

  def install
    bin.install "rone"
    bin.install "presets"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rone --version")
  end
end
