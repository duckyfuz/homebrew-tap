class Colm < Formula
    desc "macOS window switcher — hold Option, press Tab"
    homepage "https://github.com/duckyfuz/colm"
    url "https://github.com/duckyfuz/colm/archive/refs/tags/v0.1.1.tar.gz"
    sha256 "8ad5a277af55bf7c8b51cc071ccf286954ad7decf71aa817451e7c0a5df9b2c8"
    license "GPL-3.0-or-later"
    head "https://github.com/duckyfuz/colm.git", branch: "main"

    depends_on xcode: ["15.0", :build]
    depends_on :macos
    depends_on macos: :ventura

    def install
      system "swift", "build",
             "--disable-sandbox",
             "-c", "release",
             "--arch", "arm64",
             "--arch", "x86_64"
      bin.install ".build/apple/Products/Release/colm"
    end

    service do
      run [opt_bin/"colm"]
      keep_alive true
      log_path var/"log/colm.log"
      error_log_path var/"log/colm.error.log"
    end

    def caveats
      <<~EOS
        Before starting colm, grant Accessibility permission:

          colm setup

        Then start the background service:

          brew services start colm

        Config lives at ~/.config/colm/config.toml (see `colm config`).
      EOS
    end

    test do
      assert_match "colm", shell_output("#{bin}/colm --version")
    end
  end