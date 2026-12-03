# Documentation: https://docs.brew.sh/Formula-Cookbook
#                https://rubydoc.brew.sh/Formula
# PLEASE REMOVE ALL GENERATED COMMENTS BEFORE SUBMITTING YOUR PULL REQUEST!
class Assumer < Formula
  desc "AWS assume role credential wrapper"
  homepage "https://github.com/masahide/assumer"
  license "MIT"
  version "1.1.0"
  on_macos do
    on_arm do
      url "https://github.com/masahide/assumer/releases/download/v1.1.0/darwin-arm64.tar.gz"
      sha256 "6368675fb32da828c70bf06803414cfd5a615edff7c8ff8cf21f380eab344d05"
    end
    on_intel do
      url "https://github.com/masahide/assumer/releases/download/v1.1.0/darwin-amd64.tar.gz"
      sha256 "ec7acd55f9266d8d4673a4060ae7a1a4011f848c27c6d33b1ced5a7ab059ad5f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/masahide/assumer/releases/download/v1.1.0/linux-arm64.tar.gz"
      sha256 "349c3456bd5ab37c0d185b3708c7ebcbe465eed2313c2a23227186ea1871f3e7"
    end
    on_intel do
      url "https://github.com/masahide/assumer/releases/download/v1.1.0/linux-amd64.tar.gz"
      sha256 "4ab6655a1da4d70ca487faf0c16e59bb8d139e3577bf37158f103bf609100bdd"
    end
  end

  # depends_on "cmake" => :build

  def install
    system "chmod", "755", "assumer"
    bin.install "assumer"
  end

  test do
    assert_match "version #{version},", shell_output("#{bin}/assumer --version")
  end
end
