# Repository Guidelines

- Put host-specific settings in `modules/hosts/<host>/` and shared settings in feature modules.
- Use NixOS or nix-darwin for system settings and Home Manager for user settings.
- The flake imports every `.nix` file under `modules/`. Stage new files before evaluating.
- For Nix changes, run `nix fmt` and `nix flake check --all-systems` from the repo root.
- Verify changed behavior on the target host and report what you checked.
- Keep commit subjects short and imperative. Prefix them with the affected area or change type. Start both the prefix and the verb after it with a lowercase letter.
