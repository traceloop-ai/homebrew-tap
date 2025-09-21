class Traceloop < Formula
  desc "Local-first observability platform for AI agents"
  homepage "https://traceloop-ai.dev"
  url "https://github.com/traceloop-ai/traceloop.git"
  head "https://github.com/traceloop-ai/traceloop.git"
  license "Apache-2.0"

  depends_on "go" => :build

  def install
    # Change to the traceloop directory
    cd "traceloop" do
      # Build the binary
      system "go", "build", "-o", "traceloop", "./cmd/traceloop"
      
      # Install the binary
      bin.install "traceloop"
    end
  end

  test do
    # Test that the binary works
    system "#{bin}/traceloop", "--help"
  end
end
