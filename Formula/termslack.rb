class Termslack < Formula
  desc "Terminal Slack client: read and write in your channels and DMs from the keyboard"
  homepage "https://github.com/TWithers/termslack"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TWithers/termslack/releases/download/v0.5.0/termslack-0.5.0-darwin-arm64.tar.gz"
      sha256 "75e366bc47bca63313029a3a8e130b5428c05f4422431b7897b869d1ec005c7d"
    end

    on_intel do
      url "https://github.com/TWithers/termslack/releases/download/v0.5.0/termslack-0.5.0-darwin-x64.tar.gz"
      sha256 "fe2006a1d774149cd5d6c59bc72c016d9f81f996c793d5776a48ce9ad2da7c59"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TWithers/termslack/releases/download/v0.5.0/termslack-0.5.0-linux-arm64.tar.gz"
      sha256 "f755587ef7824035371892e3058888642f92bee866d6f3f3bab54f49fe9bdc67"
    end

    on_intel do
      url "https://github.com/TWithers/termslack/releases/download/v0.5.0/termslack-0.5.0-linux-x64.tar.gz"
      sha256 "ff1b537efaf49f0b702db4dea453a876e5596ba8caeff54b9239f6fd804b0db0"
    end
  end

  def install
    bin.install "termslack"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/termslack --version")
  end
end
