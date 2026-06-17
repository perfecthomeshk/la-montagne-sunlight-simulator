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
git init
git add .
git commit -m "feat: publish La Montagne sunlight simulator"
gh repo create <repo-name> --public --source=. --remote=origin --push
gh api repos/:owner/<repo-name>/pages -X POST -f source.branch=main -f source.path=/
```

If `gh auth status` says the token is invalid, run:

```bash
gh auth login -h github.com
```

Then repeat the `gh repo create` and `gh api .../pages` commands.
