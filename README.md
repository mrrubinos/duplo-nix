# Duplo Nix Flake

Nix flake for [Duplo](https://github.com/mrrubinos/Duplo) - a duplicate source code block finder with Erlang support.

## Usage

```bash
# Build
nix build github:mrrubinos/nix-duplo

# Run directly
nix run github:mrrubinos/nix-duplo -- --help

# Local build
nix build
./result/bin/duplo --help
```

## Development

```bash
nix develop
```
