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

Use **Export Redacted** in Cleanup Crew to preview and save a counts-only CSV. Keep the original reports and your rules file private. The app runs locally. GitHub hosts the downloads, and [Homebrew analytics](https://docs.brew.sh/Analytics) can record the package name, install options and system details. Check your setting with `brew analytics`. Read the [privacy notice](https://github.com/Neonat/cleanupcrew#privacy-and-network) before sharing anything.

## Maintaining the package

1. On a release branch, update the version, pinned app commit and source checksum. Omit the old bottle block while building the new package.
2. Run **Package Cleanup Crew source** on the branch. Verify the archive contents, scripts and icon against the pinned source. Test the package on a Mac.
3. Upload the verified source package to a draft release for the exact tap commit. Check the digest and publish. GitHub locks the tag and assets at publication. Corrections require a new version.
4. Add the published package URL and checksum to the formula, then open a pull request. The required **Homebrew install and test** job checks the proposed formula on macOS before merge.

Keep locally compiled apps and private data out of releases.
