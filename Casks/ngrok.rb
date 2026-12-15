cask "ngrok" do
  version "3.39.15"

  if Hardware::CPU.intel?
    url "https://bin.ngrok.com/a/d5ZScppDMVk/ngrok-v3-3.39.15-darwin-amd64.zip"
    sha256 "71c864313394d6e8ee2ba1d30504b266fc6e17c4f81db000bf1a2a9df645d980"
  else
    url "https://bin.ngrok.com/a/W81Ln7Q1Qq/ngrok-v3-3.39.15-darwin-arm64.zip"
    sha256 "241cad1c75bd115fb0025241620aba27ed8fcbbb0cf1ae0ad8ca2421ebd592ab"
  end

  name "ngrok"
  desc "Reverse proxy, secure introspectable tunnels to localhost"
  homepage "https://ngrok.com/"

  binary "ngrok"

  postflight do
    set_permissions "#{staged_path}/ngrok", "0755"
  end

  zap trash: "~/.ngrok2"
end
