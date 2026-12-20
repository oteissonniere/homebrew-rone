# typed: strict
# frozen_string_literal: true

# Makes System One decision models pleasant to use from the command-line.
class Rone < Formula
  desc "Makes System One decision models pleasant to use from the command-line"
  homepage "https://github.com/oteissonniere/rone"
  version "0.6.1"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "e8f4b8623477be982e996cddd29718041b691d9723fbed1c0e30beb755b6f0b4"
  else
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-x86_64-apple-darwin.tar.gz"
    sha256 "6692abb93e6e7b8a5e39745a489f145d98f53d8502e000671bded0dda81cc753"
  end

  bottle do
    root_url "https://ghcr.io/v2/oteissonniere/rone"
    sha256 arm64_sequoia: "250520b8b49d8119bbd91f39ed1adf130a961bbaff9ba6dcf22f766cf0333c29"
    sha256 arm64_tahoe:   "6ed7f72f9cf45daf749495bedc3b42b8009738f9bd12fae8fa54960824fed20f"
  end

  def install
    bin.install "rone"
    bin.install "presets"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rone --version")
  end
end
