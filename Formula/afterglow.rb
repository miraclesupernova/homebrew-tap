class Afterglow < Formula
  desc "Publish audio plugin releases to Afterglow and seal licence-bound content"
  homepage "https://github.com/miraclesupernova/afterglow-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/miraclesupernova/afterglow-cli/releases/download/v0.3.0/afterglow_0.3.0_darwin_arm64.tar.gz"
      sha256 "5eb40af655c12610c9ddec4c07477bd4549db8b418f487afcc7a9ed479c54218"
    end
    on_intel do
      url "https://github.com/miraclesupernova/afterglow-cli/releases/download/v0.3.0/afterglow_0.3.0_darwin_amd64.tar.gz"
      sha256 "ed0e4a8726e9f023dec7c4bdd62e7fba66cb0a54503428af0f493540df10adc4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/miraclesupernova/afterglow-cli/releases/download/v0.3.0/afterglow_0.3.0_linux_arm64.tar.gz"
      sha256 "4f14e89ec768a01b700780585719df93ef549df3df513241a1e7e0242ee5ad6b"
    end
    on_intel do
      url "https://github.com/miraclesupernova/afterglow-cli/releases/download/v0.3.0/afterglow_0.3.0_linux_amd64.tar.gz"
      sha256 "53b3cb8212b7ed00b38dcbdebfb61fd85cfdae64a1d96afb46c6451f1bf56265"
    end
  end

  def install
    bin.install "afterglow"
  end

  test do
    assert_match "afterglow #{version}", shell_output("#{bin}/afterglow version")
  end
end
