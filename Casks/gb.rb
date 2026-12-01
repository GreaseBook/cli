cask "gb" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.12"
  sha256 arm:   "a101c72e4293c1d5c498a2240223137962eba9650b330ee35a1678d46b361d8a",
         intel: "186363584a19a90809eb98894d57d27b9d234394d3a24e6a81b638db6edfb61b"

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
