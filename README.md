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
```
