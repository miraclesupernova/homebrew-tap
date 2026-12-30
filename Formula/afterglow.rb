class Afterglow < Formula
  desc "Publish audio plugin releases to Afterglow and seal licence-bound content"
  homepage "https://github.com/miraclesupernova/afterglow-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/miraclesupernova/afterglow-cli/releases/download/v0.3.1/afterglow_0.3.1_darwin_arm64.tar.gz"
      sha256 "7c65fc10e450a946a290b441cae2ad4b6ffabf160266bb33cb4f7e9d5e9cc938"
    end
    on_intel do
      url "https://github.com/miraclesupernova/afterglow-cli/releases/download/v0.3.1/afterglow_0.3.1_darwin_amd64.tar.gz"
      sha256 "3d5a1749e027bbb226f58e7ba2d98ae346f53b929cd27793d8559a1fc8abd440"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/miraclesupernova/afterglow-cli/releases/download/v0.3.1/afterglow_0.3.1_linux_arm64.tar.gz"
      sha256 "0f86460aaecd5ba97f35d53aa9bd8afb4e744428c2942850937b842a64bd62e6"
    end
    on_intel do
      url "https://github.com/miraclesupernova/afterglow-cli/releases/download/v0.3.1/afterglow_0.3.1_linux_amd64.tar.gz"
      sha256 "b5d314b46aaa47767ebe1b9439bf86cbefed3dd40aae2aa01afbc20edd7f72e0"
    end
  end

  def install
    bin.install "afterglow"
  end

  test do
    assert_match "afterglow #{version}", shell_output("#{bin}/afterglow version")
  end
end
