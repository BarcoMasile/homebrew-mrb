# homebrew-mrb

Homebrew formulae for installing [Marco Basile (`BarcoMasile`)](https://github.com/BarcoMasile) tools on macOS and Linux through the [Homebrew](https://brew.sh/) package manager.

## What is a Tap?

A third-party repository providing installable packages (formulae and casks) for Homebrew on macOS and Linux. See more at https://docs.brew.sh/Taps.

## How Do I Install Packages from Here?

Install any formula directly using its fully qualified name:

```sh
brew install BarcoMasile/mrb/<formula>
```

For example, to install `ytw`:

```sh
brew install BarcoMasile/mrb/ytw
```

You can also add the tap first so its formulae appear in `brew search` results:

```sh
brew tap BarcoMasile/mrb
brew install BarcoMasile/mrb/<formula>
```

Note: to clone the tap via an explicit HTTPS URL:

```sh
brew tap BarcoMasile/mrb https://github.com/BarcoMasile/homebrew-mrb
```

While you can search across taps, always use the fully qualified name (including the `BarcoMasile/mrb/` prefix) when referring to formulae from external taps outside of search.

## Trusting Formulae from This Tap

Homebrew ignores formulae, casks, and commands from third-party taps until they are trusted (see `brew trust --help`). Installing with the fully qualified name (`brew install BarcoMasile/mrb/<formula>`) trusts that formula automatically.

If you added the tap first with `brew tap BarcoMasile/mrb`, trust only the formulae you need rather than the whole tap:

```sh
brew trust --formula BarcoMasile/mrb/<formula>
```

## Formulae

| Repository | Formula | Description |
| ---------- | ------- | ----------- |
| [ytw](https://github.com/BarcoMasile/ytw) | [formula](Formula/ytw.rb) | Wrapper for `yt-dlp` with recursive deduplication, JSON output, and a persistent `tmux` download queue |
| [ghpr](https://github.com/BarcoMasile/ghpr) | [formula](Formula/ghpr.rb) | Interactive GitHub PR reviewer CLI launching `omp` sessions in `tmux` |
| [comicsorter](https://github.com/BarcoMasile/comicsorter) | [formula](Formula/comicsorter.rb) | CLI to sort weekly comics, track series, inject `ComicInfo.xml`, and serve OPDS 1.2 (private repo for now) |

## Documentation

`brew help`, `man brew`, or check [Homebrew's documentation](https://docs.brew.sh/).
