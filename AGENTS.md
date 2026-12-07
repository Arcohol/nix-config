# Repository Guidelines

## Project Structure

`flake.nix` declares the inputs and loads Nix files recursively from `modules/`
through flake-parts. `flake.lock` pins the inputs, and `modules/default.nix`
defines supported systems, host outputs, and formatting.

Keep machine-specific configuration in `modules/hosts/` and reusable
configuration in the relevant feature module. Keep supporting files alongside
the modules that reference them.

## Formatting and Validation

Run these commands from the repository root with flakes enabled.

- `nix fmt` applies the repository’s Nix formatting rules.
- `nix flake check --all-systems` runs the flake checks used in CI.
- `nix build` builds the affected host’s system output before activation. Look
  up host definitions under `modules/hosts/`.

Build each affected configuration on a compatible system. For changes that
affect runtime behavior, verify that behavior on the target host and record what
you checked.

## Module Style

Use two-space indentation and lowercase, hyphenated filenames. Define system
settings in the appropriate NixOS or nix-darwin module and user settings in Home
Manager. Add new source files to Git before evaluating the flake so Nix can see
them.

## Commits and Pull Requests

Use short, imperative commit subjects. Follow the existing convention of a
change type and an optional scope.

In pull requests, explain the change, identify affected configurations, and
report validation results. Link related issues when available and include
screenshots when they help reviewers verify a visual change.
