# Neonat Homebrew tap

[Cleanup Crew](https://github.com/Neonat/cleanupcrew) is a native Mac app for previewing and organising Downloads.

## Install Cleanup Crew

Use a current [Homebrew](https://brew.sh/) installation on macOS 14 or later with Swift 6 from Xcode or its Command Line Tools.

```sh
brew install neonat/tap/cleanupcrew
cleanupcrew
```

The [formula](Formula/cleanupcrew.rb) pins the source and verifies a SHA-256 checksum. The portable Homebrew package contains Swift source, the app icon, scripts and package metadata. Your Mac compiles and signs the app during installation. No Apple Developer Program membership is needed. This local build has no Apple notarisation ticket.

Use `cleanupcrew --reveal` to find the app in Finder. Run `cleanupcrew --version` to check the installed version or `cleanupcrew --verify` to verify the local signature and bundle without launching it.

To update, quit Cleanup Crew and run `brew update` followed by `brew upgrade neonat/tap/cleanupcrew`. If a local build is interrupted, check `swift --version` and run `brew postinstall neonat/tap/cleanupcrew` to finish installation.

Read the project's [privacy and security notes](https://github.com/Neonat/cleanupcrew/blob/main/SECURITY.md) before choosing a folder. Only use folders you control.

## Maintaining the package

On a release branch, update the formula's version, pinned Git commit and source checksum. Omit the previous version's bottle block for the build. Run the manual **Package Cleanup Crew source** workflow on that branch. Check the archive and icon against the pinned source, inspect the generated scripts and test a fresh install on a Mac. Publish the reviewed source archive on this tap's GitHub Releases, add its unique URL and checksum to the formula, then merge the branch. Never upload a locally compiled app as the Homebrew source package.
