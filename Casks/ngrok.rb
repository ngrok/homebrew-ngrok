cask "ngrok" do
  version "3.39.14"

  if Hardware::CPU.intel?
    url "https://bin.ngrok.com/a/2HcQJ6GUpFJ/ngrok-v3-3.39.14-darwin-amd64.zip"
    sha256 "88ab7b4ca119c6a80cb691623b9b3c636906bf48a9096bf5d9c1ab34c083af45"
  else
    url "https://bin.ngrok.com/a/joWxA3PXCEm/ngrok-v3-3.39.14-darwin-arm64.zip"
    sha256 "cf949625582e40a9b33bf18af396cfdeab1e95b1fc0246dbfe54447e01f97abf"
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
