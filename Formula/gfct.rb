# typed: false
# frozen_string_literal: true

class Gfct < Formula
  desc "GitFacet CLI — OIDC login to a gateway and git credential helper"
  homepage "https://gitfacet.com"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.2.2/gfct-v0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "65c2aeecc32cdb76a27ef639e60b80e2fa706e61e77d825fb7d045dbe961775f"
    end
    on_intel do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.2.2/gfct-v0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "773bc610932393ab09db2dfc288539a4200159434ea76dca890cdabfe08c6f50"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.2.2/gfct-v0.2.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "864185efbf2273f3762a70c74dbeed6c112029038d594be462b1814b26ccf909"
    end
    on_intel do
      url "https://github.com/gitfacet/homebrew-tap/releases/download/v0.2.2/gfct-v0.2.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c234a11e8ce6158cbc082566a2619565695bc1aae56470e40c3e8d38eb6a6474"
    end
  end

  def install
    bin.install "gfct"
  end

  test do
    assert_match "gfct #{version}", shell_output("#{bin}/gfct --version")
  end
end
