cask "gb" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.13"
  sha256 arm:   "fb290a5f6bff7d4513ad56da01f1da057c5f408b4766be6e6a10a8b5fd6a1d3d",
         intel: "6d7e9d50b5093740c54867de772a62cca4969e823f47b138e9236a9f8464a7eb"

  url "https://github.com/GreaseBook/cli/releases/download/v#{version}/gb_#{version}_darwin_#{arch}.tar.gz"
  name "GreaseBook CLI"
  desc "Read your GreaseBook data from the terminal"
  homepage "https://cli.greasebook.com"

  binary "gb"
  bash_completion "completions/gb.bash"
  zsh_completion "completions/_gb"
  fish_completion "completions/gb.fish"

  # Temporary until the binary is signed and notarized: without it Gatekeeper blocks the first run. Remove it then.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{staged_path}/gb"]
  end
end
