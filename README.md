# Nakazawa Tech on Homebrew

Install [Idee](https://github.com/nkzw-tech/notes/releases) for Markdown and text files or [Codiff](https://github.com/nkzw-tech/codiff/releases) for Git changes on a Mac with Apple Silicon.

```sh
brew install --cask nkzw-tech/tap/idee
brew install --cask nkzw-tech/tap/codiff
```

## Moving from Notes to Idee

The Notes cask is deprecated. Idee is currently in beta.

Quit Notes, install Idee and open your existing folder. Choose **Use files as they are** to keep the folder structure. Once you’ve checked your files in Idee, remove the old app.

```sh
brew uninstall --cask nkzw-tech/tap/notes
```

Avoid `--zap` because the apps share local settings.
