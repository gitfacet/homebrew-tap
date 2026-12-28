# typed: false
# frozen_string_literal: true

class Gfct < Formula
  desc "GitFacet CLI — OIDC login to a gateway and git credential helper"
  homepage "https://gitfacet.com"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.3.0/gfct-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "a2cc1c12a5667f1dd042937488dce0ebd947a4b1389ca418f49d456e5f34ccc5"
    end
    on_intel do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.3.0/gfct-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "038277441023e301a6e7143a1b24554aa25392a6e9df86a5d50b86e8601b36c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.3.0/gfct-v0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5fadfcd5d839503bde651af6fb31d9712269a23517071fe7a4713152baefdcc2"
    end
    on_intel do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.3.0/gfct-v0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e341c07c00a58095c5aa16681648e7b5422cdd113be9d9155074595258773b72"
    end
  end

  def install
    bin.install "gfct"
  end

  test do
    assert_match "gfct #{version}", shell_output("#{bin}/gfct --version")
  end
end
