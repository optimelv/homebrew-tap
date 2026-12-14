# Relay for Mac

Apple silicon, macOS 13 or newer. [First open and installation options](https://github.com/optimelv/relay/blob/main/INSTALL.md).

### Local build

    brew install optimelv/tap/relay-installer && relay-installer install

To update, quit Relay and run `brew upgrade optimelv/tap/relay-installer && relay-installer update`. To remove, run `relay-installer uninstall && brew uninstall optimelv/tap/relay-installer`.

### Prebuilt DMG

    brew install --cask optimelv/tap/relay
    brew upgrade --cask optimelv/tap/relay
    brew uninstall --cask optimelv/tap/relay

Quit Relay before updates or removal. Use only one installation method. This free build is not notarized by Apple.
