# GENERATED from packaging/homebrew/silo.rb.tmpl by tools/render-formula.ts.
# Edit the template in org-quicko/silo, not this file: the release workflow
# overwrites it on every tag.
class Silo < Formula
  desc "Minimal, self-hostable headless CMS with JSON Schema collections"
  homepage "https://github.com/org-quicko/silo"
  version "1.9.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/org-quicko/silo/releases/download/v1.9.0/silo-1.9.0-darwin-arm64.tar.gz"
      sha256 "5b29f09e928f89d403e2ff2980562d63a072e4566fb36d889b69bbacc1be643e"
    end
    on_intel do
      url "https://github.com/org-quicko/silo/releases/download/v1.9.0/silo-1.9.0-darwin-x64.tar.gz"
      sha256 "b1c2e4b5ff98d95aa0928defa67ceb382bba75672dcf4a4a9601ff6ca50730ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/org-quicko/silo/releases/download/v1.9.0/silo-1.9.0-linux-arm64.tar.gz"
      sha256 "628d31b2c973032079ecf66331a85336fc02df337c9bd10dd3c97d6ee14d9b3a"
    end
    on_intel do
      url "https://github.com/org-quicko/silo/releases/download/v1.9.0/silo-1.9.0-linux-x64.tar.gz"
      sha256 "de5570abf575ea5610df8630d94037bc830247b957392de9298888ee3976bdfa"
    end
  end

  livecheck do
    url :homepage
    strategy :github_latest
  end

  def install
    bin.install "silo"
  end

  # `brew services` starts silo with an explicit data directory, because the
  # default is `./silo_data` relative to the working directory and a service has
  # no meaningful one. Everything a run produces — database, media, log — then
  # lives under Homebrew's prefix instead of wherever the user last stood.
  def post_install
    (var/"silo").mkpath
    (var/"log").mkpath
  end

  service do
    run [opt_bin/"silo", "serve", "--data", var/"silo", "--log-file", var/"log/silo.log"]
    keep_alive true
    working_dir var/"silo"
    log_path var/"log/silo.log"
    error_log_path var/"log/silo.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/silo version")

    # Offline, and it exercises the parts a broken build breaks first: argv
    # parsing, the config writer, and the filesystem.
    system bin/"silo", "init", "--config", testpath/"silo.toml"
    assert_path_exists testpath/"silo.toml"
  end
end
