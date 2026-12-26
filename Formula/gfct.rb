# typed: false
# frozen_string_literal: true

class Gfct < Formula
  desc "GitFacet CLI — OIDC login to a gateway and git credential helper"
  homepage "https://gitfacet.com"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.2.1/gfct-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "1fcbc10cf7452fb1431373c6166e92443a29a0a7ca9dc7bc25217bfebe1081e9"
    end
    on_intel do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.2.1/gfct-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "421515b2abcd716241862917f0530201df525c30f2a6b5f9d7e9b783689396dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.2.1/gfct-v0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "54506c1051df1432e408219a8be921528751c3cfa81f052837d3889eea6dd545"
    end
    on_intel do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.2.1/gfct-v0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ce9e9a63dc4348567d499c2bb845be13c213cefe110ea4bb364ba994efc4e055"
    end
  end

  def install
    bin.install "gfct"
  end

  test do
    assert_match "gfct #{version}", shell_output("#{bin}/gfct --version")
  end
end
