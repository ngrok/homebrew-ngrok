cask "ngrok" do
  version "3.39.17"

  if Hardware::CPU.intel?
    url "https://bin.ngrok.com/a/5UszuDAZ31s/ngrok-v3-3.39.17-darwin-amd64.zip"
    sha256 "1fdf481556f61825ebd56a369ee2c1076c087f75bbee6effd36f4bc12031bc53"
  else
    url "https://bin.ngrok.com/a/6J8G8t24u7C/ngrok-v3-3.39.17-darwin-arm64.zip"
    sha256 "8d0f21911dd37c81c07d90b0a3d05a643a10578645e98edd185fa58d0920eed4"
  end

  name "ngrok"
  desc "Reverse proxy, secure introspectable tunnels to localhost"
  homepage "https://ngrok.com/"

  binary "ngrok"

  postflight_steps do
    set_permissions "#{staged_path}/ngrok", "0755"
  end

  zap trash: "~/.ngrok2"
end
