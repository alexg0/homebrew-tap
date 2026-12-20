class SatmuxFlight < Formula
  desc "Cut in-flight Wi-Fi latency with a short-lived relay on Fly.io"
  homepage "https://github.com/alexg0/satmux-flight"
  url "https://github.com/alexg0/satmux-flight/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "2e8d9e42509d4f4b648cf89db24163a15e4abe2fda6e6028a5c7dd8d9677d386"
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

      No `satmux` alias is installed, because voska/satmux uses that command name.
      To add one yourself: alias satmux=satmux-flight
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/satmux-flight --version")
    system bin/"satmux-flight", "doctor", "--offline"
  end
end
