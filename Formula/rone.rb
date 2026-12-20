# typed: strict
# frozen_string_literal: true

# Makes System One decision models pleasant to use from the command-line.
class Rone < Formula
  desc "Makes System One decision models pleasant to use from the command-line"
  homepage "https://github.com/oteissonniere/rone"
  version "0.6.2"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "8e209d31b4dc6860431c6fe55d02a8f5828feb9ca45ff7cb7c1c43a5f8348534"
  else
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-x86_64-apple-darwin.tar.gz"
    sha256 "0f84fbe841ada9f14c813cbb0b0eb57e92e321121795a31b3b321ecedf4ee1c1"
  end

  bottle do
    root_url "https://ghcr.io/v2/oteissonniere/rone"
    sha256 arm64_sequoia: "386ecfab856b8130bebbf2e2d789319e3c74599806a7e0d979b2083d82d4802d"
    sha256 arm64_tahoe:   "869df3014677fcfde81d04a4020224faccb7bbb96c9cbe255330424e5f0dbf9b"
  end

  def install
    bin.install "rone"
    bin.install "presets"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rone --version")
  end
end
