# Tiberiu-dascal Tap

## How do I install packages?

`brew install tiberiu-dascal/tap/<package>`

You can also run `brew tap tiberiu-dascal/tap` and then install by name.
If a formula and a cask share a name, use `brew install --cask` to select the cask.

Or, in a `brew bundle` `Brewfile`:

```ruby
tap "tiberiu-dascal/tap"
brew "<formula>"
cask "<cask>"
```

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
