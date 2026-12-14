# UDYAT Homebrew tap

Install [Tonka](https://github.com/nilparra-dev/tonka) on macOS or Linux with glibc.
The formula uses the prebuilt release for Apple Silicon, Intel x64, Linux ARM64 or Linux x64.

```sh
brew install nilparra-dev/tap/tonka
tonka --version
```

Follow the [quickstart](https://tonka.udyat.dev/docs/) to try Tonka in a new Git repository.
The optional agent skill is at `$(brew --prefix tonka)/share/tonka/skills/tonka/SKILL.md`.

To update or uninstall:

```sh
brew upgrade nilparra-dev/tap/tonka
brew uninstall nilparra-dev/tap/tonka
```

## Updating the formula

After a Tonka release, run `python scripts/update-tonka.py v0.1.0-rc.1` with the new tag.
The script reads the four archive digests from GitHub with `gh`. Review `git diff` and
open a pull request. CI installs, tests and removes Tonka on all four targets.
