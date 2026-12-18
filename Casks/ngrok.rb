cask "ngrok" do
  version "3.39.16"

  if Hardware::CPU.intel?
    url "https://bin.ngrok.com/a/7yThuJG3gkn/ngrok-v3-3.39.16-darwin-amd64.zip"
    sha256 "0c0f107574639af37287a3c5650db6cd817dc61b2a45c45f9570ad0efd2932b1"
  else
    url "https://bin.ngrok.com/a/6jfPuXZimW/ngrok-v3-3.39.16-darwin-arm64.zip"
    sha256 "78c1e19887b8f5e27c974090650dd9c8d620ac931d187c168abe50f88ab5cb2b"
  end

  name "ngrok"
  desc "Reverse proxy, secure introspectable tunnels to localhost"
  homepage "https://ngrok.com/"

  binary "ngrok"
  # `ngrok completion` ignores its arguments and picks the shell from `$SHELL`,
  # which it only recognises when the value looks like a path (e.g. `/bin/zsh`).
  # Homebrew sets `$SHELL` to the bare shell name (`zsh`), which ngrok treats as
  # bash, so go through `env` to hand it the path-like `$SHELL` it expects.
  generate_completions_from_executable "/usr/bin/env", "SHELL=/bin/bash",
                                       "#{staged_path}/ngrok", "completion",
                                       base_name: "ngrok", shells: [:bash], shell_parameter_format: :none
  generate_completions_from_executable "/usr/bin/env", "SHELL=/bin/zsh",
                                       "#{staged_path}/ngrok", "completion",
                                       base_name: "ngrok", shells: [:zsh], shell_parameter_format: :none
  generate_completions_from_executable "/usr/bin/env", "SHELL=/bin/fish",
                                       "#{staged_path}/ngrok", "completion",
                                       base_name: "ngrok", shells: [:fish], shell_parameter_format: :none

  postflight do
    set_permissions "#{staged_path}/ngrok", "0755"
  end

  zap trash: "~/.ngrok2"
end
