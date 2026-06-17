# GitHub Pages Deployment

This folder is a static site. It can be deployed directly from the `main` branch
root using GitHub Pages.

## Quick URLs

After Pages is enabled, open:

- `https://<user>.github.io/<repo>/la-montagne.html`
- `https://<user>.github.io/<repo>/index.html?config=examples/la_montagne_rough.json`
- `https://<user>.github.io/<repo>/editor.html`

## Deployment Steps

```bash
cd /Users/Kent/Desktop/codex_test/building-sunlight-simulator
./publish-github-pages.sh la-montagne-sunlight-simulator
```

If `gh auth status` says the token is invalid, run:

```bash
gh auth login -h github.com
```

Then repeat:

```bash
./publish-github-pages.sh la-montagne-sunlight-simulator
```

The script creates a public repository, pushes the current static site, enables
GitHub Pages from `main` branch root, and prints the final URL.
