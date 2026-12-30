class Afterglow < Formula
  desc "Publish audio plugin releases to Afterglow and seal licence-bound content"
  homepage "https://github.com/miraclesupernova/afterglow-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/miraclesupernova/afterglow-cli/releases/download/v1.0.0/afterglow_1.0.0_darwin_arm64.tar.gz"
      sha256 "93306b0da32f214855e977a769e871718ca3d000d7f2265429b8efacb66a8087"
    end
    on_intel do
      url "https://github.com/miraclesupernova/afterglow-cli/releases/download/v1.0.0/afterglow_1.0.0_darwin_amd64.tar.gz"
      sha256 "3546fac257a0e8883e4aacd7c221de95774f076fec4226fb1fddb476fe72536b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/miraclesupernova/afterglow-cli/releases/download/v1.0.0/afterglow_1.0.0_linux_arm64.tar.gz"
      sha256 "aa66e55449cd6e43a05c8230f8f04850bbe0da0aa9490196254fab4fe72f20f7"
    end
    on_intel do
      url "https://github.com/miraclesupernova/afterglow-cli/releases/download/v1.0.0/afterglow_1.0.0_linux_amd64.tar.gz"
      sha256 "2490fd5315d00c4527784ec75fe1df81a32e51ceb317d6e7634b6e3826da72bd"
    end
  end

  def install
    bin.install "afterglow"
  end

  test do
    assert_match "afterglow #{version}", shell_output("#{bin}/afterglow version")
  end
end
