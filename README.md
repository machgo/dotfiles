# dotfiles

## Setup on a new machine

### 1. Link configuration files

```sh
./install.sh
```

### 2. Install `mise`

**macOS:**

```sh
brew install mise
```

**Ubuntu:**

```sh
curl https://mise.run | sh
```

### 3. Reload shell

```sh
exec zsh
```

### 4. Install tools and system packages

```sh
mise install
mise bootstrap packages apply
mise run themes
```

## Updating

After pulling updated tool versions (e.g. merged Renovate PRs):

```sh
git pull
mise install
mise bootstrap packages upgrade
mise run themes
```

Update `mise` itself:

- **macOS:** `brew upgrade mise`
- **Ubuntu:** `mise self-update`
