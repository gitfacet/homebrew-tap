# GitFacet Homebrew Tap (`gfct`)

Official Homebrew tap and precompiled release binaries for [`gfct`](https://gitfacet.com), the GitFacet CLI (OIDC login to a GitFacet gateway and scoped `git` credential helper).

## Install

### Homebrew (macOS & Linux)

```bash
brew install gitfacet/tap/gfct
```

### Without Homebrew (Linux / CI)

```bash
curl -fsSL https://gitfacet.com/install.sh | sh
```

## Getting started

```bash
gfct auth login --url https://git.gitfacet.com
git clone https://git.gitfacet.com/<workspace>/workspace.git
```

Full documentation: [https://gitfacet.com/docs#cli](https://gitfacet.com/docs#cli)

> `Formula/gfct.rb` and release tarballs are published automatically by the GitFacet CLI release workflow.
