# Homebrew tap for slytech

```bash
brew install --cask slyotis/slytech/slycbar
```

This installs `slycbar.app` and puts `slycbar` on your PATH. It needs Apple silicon, macOS 14 or later and the `postgresql@18` formula, which the cask pulls in. Slyed's cask, `slyotis/slytech/slyed`, comes later from the same tap.

On a fresh Homebrew, trust the tap first:

```bash
brew trust slyotis/slytech
```

The casks in `Casks/` are written by each app's release workflow, not by hand. Their source lives in each repo's `packaging/homebrew/Casks`, for slycbar in [`packaging/homebrew`](https://github.com/SlyOtis/slycbar/tree/main/packaging/homebrew), so changes go there.
