class Miranda < Formula
  desc "Non-strict purely functional language that inspired Haskell"
  homepage "https://www.cs.kent.ac.uk/people/staff/dat/miranda/"
  url "https://codeberg.org/DATurner/miranda/releases/download/miranda-2.067/miranda-2.067.tar.gz"
  sha256 "0faea034331b9d465c1c02a7087f69482ed3a6f0316195235be219e259b84ed0"
  license "BSD-2-Clause"

  def install
    inreplace "steer.c" do |s|
      s.gsub! "/usr/lib/miralib", "#{lib}/miralib"
      s.gsub! "/usr/local/lib/miralib", "#{lib}/miralib"
    end
    system "make"
    bin.install "mira"
    lib.install "miralib"
    man1.install "mira.1"
  end

  test do
    (testpath/"script.m").write 'main = "hello"'
    assert_match "hello", shell_output("#{bin}/mira -exec #{testpath}/script.m")
  end
end
