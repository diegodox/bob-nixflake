# Bob Neovim Version Manager - Nix Flake

A Nix flake for [Bob](https://github.com/MordechaiHadad/bob), the Neovim version manager, with Cachix binary cache support.

## Features

- ✅ Bob Neovim version manager packaged as a Nix flake
- ✅ Cachix binary cache for faster builds
- ✅ GitHub Actions CI/CD pipeline
- ✅ Development shell included

## Usage

### Using the binary cache

Add the Cachix binary cache to speed up builds:

```bash
cachix use bob-neovim
```

### Running Bob directly

```bash
nix run github:yourusername/bob-nixflake
```

### Installing Bob

```bash
nix profile install github:yourusername/bob-nixflake
```

### Development

Enter the development shell:

```bash
nix develop
```

This provides you with:
- Bob Neovim version manager
- Neovim

### Building locally

```bash
nix build
```

## Setup for Repository Maintainers

### Cachix Setup

1. Create a Cachix cache at [cachix.org](https://cachix.org)
2. Generate an auth token
3. Add the token as `CACHIX_AUTH_TOKEN` in GitHub repository secrets
4. Update the cache name in `.github/workflows/cachix.yml` if different from `bob-neovim`

### GitHub Repository Setup

1. Create a new repository on GitHub
2. Clone this repository
3. Push to your GitHub repository:

```bash
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/yourusername/bob-nixflake.git
git push -u origin main
```

## About Bob

Bob is a cross-platform and easy-to-use Neovim version manager that allows you to easily install and switch between different versions of Neovim.

## License

This flake packaging is provided under the MIT license. Bob itself is licensed under the MIT license.