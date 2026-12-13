class Cleanupcrew < Formula
  desc "Preview and organise downloads with personal rules in a native Mac app"
  homepage "https://github.com/Neonat/cleanupcrew"
  url "https://github.com/Neonat/cleanupcrew/archive/4114ea6928bcba4a7dae4a647fc5825d170378be.tar.gz"
  version "1.1.2"
  sha256 "7ce97f04a200578bde4e2c43c5182e80d88ac5e375c22046dcdf729f0fc6a206"
  license "MIT"

  bottle do
    root_url "https://github.com/Neonat/homebrew-tap/releases/download/cleanupcrew-1.1.2"
    sha256 cellar: :any_skip_relocation, all: "53d61387d327e356fa6a53f54a36b1336a33710e32f1e56330b1b3f273aa05b6"
  end

  depends_on macos: :sonoma

  # The portable package contains only source and scripts. Each Mac builds its own executable.
  def install
    libexec.install "Package.swift", "LICENSE", "Sources", "Tests"
    (libexec/"Resources").install "Resources/AppIcon.icns"
    (libexec/"Scripts").install "Scripts/bundle-app.sh", "Scripts/verify-app.sh"
    (libexec/"build-local").write <<~'SH'
      #!/bin/bash
      set -euo pipefail
      export PATH=/usr/bin:/bin:/usr/sbin:/sbin
      cd "$(dirname "$0")"
      if [[ -e cleanupcrew.app || -L cleanupcrew.app ]]; then
        exec Scripts/verify-app.sh --local "$PWD/cleanupcrew.app"
      fi
      stage="$(mktemp -d "${TMPDIR:-/tmp}/cleanupcrew-build.XXXXXX")"
      export CLANG_MODULE_CACHE_PATH="$stage/modules"
      # Homebrew sandboxes this step. Match its Swift helper to avoid a nested SwiftPM sandbox.
      swift build --disable-sandbox -c release --product cleanupcrew --disable-local-rpath \
        --scratch-path "$stage/work" --cache-path "$stage/cache" \
        --config-path "$stage/config" --security-path "$stage/security" \
        -Xswiftc -debug-prefix-map -Xswiftc "$PWD=."
      Scripts/bundle-app.sh "$stage/work/release/cleanupcrew" "$stage/cleanupcrew.app"
      mv -n "$stage/cleanupcrew.app" .
      Scripts/verify-app.sh --local "$PWD/cleanupcrew.app"
    SH
    chmod 0755, libexec/"build-local"

    (bin/"cleanupcrew").write <<~'SH'
      #!/bin/sh
      set -e
      libexec="$(/bin/realpath "$(/usr/bin/dirname "$(/bin/realpath "$0")")/../libexec")"
      app="$libexec/cleanupcrew.app"
      usage="Usage: cleanupcrew [--version | --verify | --reveal | --help]"
      if [ "$#" -gt 1 ]; then
        echo "$usage" >&2
        exit 2
      fi
      if [ ! -x "$app/Contents/MacOS/cleanupcrew" ]; then
        echo "Check your Swift 6 tools, then run brew postinstall neonat/tap/cleanupcrew." >&2
        exit 1
      fi
      case "$1" in
        "") exec /usr/bin/open "$app" ;;
        --reveal) exec /usr/bin/open -R "$app" ;;
        --verify) exec "$libexec/Scripts/verify-app.sh" --local "$app" ;;
        --version) exec /usr/bin/plutil -extract CFBundleShortVersionString raw "$app/Contents/Info.plist" ;;
        --help|-h) echo "$usage" ;;
        *) echo "$usage" >&2; exit 2 ;;
      esac
    SH
  end

  post_install_steps do
    run "build-local", base: :libexec
  end

  def caveats
    <<~EOS
      Run cleanupcrew to open the app or cleanupcrew --reveal to show it in Finder.
      Your Mac compiles and signs this copy locally. Use Preview Sort before moving files.
    EOS
  end

  test do
    app = libexec/"cleanupcrew.app"
    assert_predicate app/"Contents/MacOS/cleanupcrew", :executable?
    system "/usr/bin/cmp", libexec/"Resources/AppIcon.icns", app/"Contents/Resources/AppIcon.icns"
    assert_equal version.to_s, shell_output("#{bin}/cleanupcrew --version").strip
    assert_match "Usage: cleanupcrew", shell_output("#{bin}/cleanupcrew --help")
    system bin/"cleanupcrew", "--verify"
  end
end
