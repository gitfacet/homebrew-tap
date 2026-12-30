# typed: false
# frozen_string_literal: true

class Gfct < Formula
  desc "GitFacet CLI — OIDC login to a gateway and git credential helper"
  homepage "https://gitfacet.com"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.6.0/gfct-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "14722d84f39d6c4833c806fc62d0a2a6b4045b6173dbcaa705df1b07950958db"
    end
    on_intel do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.6.0/gfct-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "71e9f977a52a70cea262262416c350498bf85d76afd29adfcced98f38ffeddf9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.6.0/gfct-v0.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e9571ca2c4eb0d10bce269df8cd64d7808f389b422073370b18d339c3e4b3d70"
    end
    on_intel do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.6.0/gfct-v0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "87868b54f9c6d641b1c78e2600f326e86a917a1ce18f9f108824530710d2bfc4"
    end
  end

  def install
    bin.install "gfct"
  end

  test do
    assert_match "gfct #{version}", shell_output("#{bin}/gfct --version")
  end
end
