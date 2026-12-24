# typed: strict
# frozen_string_literal: true

# Makes System One decision models pleasant to use from the command-line.
class Rone < Formula
  desc "Makes System One decision models pleasant to use from the command-line"
  homepage "https://github.com/oteissonniere/rone"
  version "0.7.0"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "b747849113ecdd63bc82f637fb16a00f9236a90f3af14f483a9ae6d85962614f"
  else
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-x86_64-apple-darwin.tar.gz"
    sha256 "0bc499c729f61bae9b584423577f34776440930e6feb01f04f88fdf6e62e0406"
  end

  bottle do
    root_url "https://ghcr.io/v2/oteissonniere/rone"
    sha256 arm64_sequoia: "c00397acf55704588c578cca5beca52eb57cdb332beb34a63a7476ec4a19363b"
    sha256 arm64_tahoe:   "d56c078fb713e283bab75d48cdc2fccd0ea04b837d0f5431258758bbaa9e70f3"
  end

  def install
    bin.install "rone"
    bin.install "presets"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rone --version")
  end
end
