class SatmuxFlight < Formula
  desc "Cut in-flight Wi-Fi latency with a short-lived relay on Fly.io"
  homepage "https://github.com/alexg0/satmux-flight"
  url "https://github.com/alexg0/satmux-flight/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "a64595fa307153d27acc554f2635f17c5a0a3ac7d2c24a47b5cd443c94145f2e"
  license "MIT"

  depends_on "go" => :build
  depends_on "flyctl" => :recommended

  def install
    ldflags = "-X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags:), "./cmd/satmux-flight"
  end

  def caveats
    <<~EOS
      Run `satmux-flight doctor` to check your setup (Fly.io login, config and network)
      before your flight, then `satmux-flight up` to start.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/satmux-flight --version")
    system bin/"satmux-flight", "doctor", "--offline"
  end
end
