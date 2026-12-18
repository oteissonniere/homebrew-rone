# typed: strict
# frozen_string_literal: true

# Makes System One decision models pleasant to use from the command-line.
class Rone < Formula
  desc "Makes System One decision models pleasant to use from the command-line"
  homepage "https://github.com/oteissonniere/rone"
  version "0.5.0"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "c14c073f5ee446b2793a301edb9dc67b9b3d597ef8ba0cf1faff19b0a41aeb3b"
  else
    url "https://github.com/oteissonniere/rone/releases/download/v#{version}/rone-v#{version}-x86_64-apple-darwin.tar.gz"
    sha256 "5b24a6a7510a080baedcb028bbf43752eca48075f57f28411b7a90dd37fb6e3d"
  end

  bottle do
    root_url "https://ghcr.io/v2/oteissonniere/rone"
    sha256 arm64_sequoia: "5008eb6b7fbfe853842b5feaf3a88868a4e8a3ccb4fb6573ec9b255c95bd7c0b"
    sha256 arm64_tahoe:   "d963a8216b7aed51e846e5a08f17c05f991e15b2609561bd6e9d5527c4618b77"
  end

  def install
    bin.install "rone"
    bin.install "presets"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rone --version")
  end
end
