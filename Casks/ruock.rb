cask "ruock" do
  version "1.0.0"
  sha256 :no_check

  url "https://github.com/ded-furby/ruock/releases/download/#{version}/Ruock-#{version}.zip"
  name "Ruock"
  desc "Mechanical keyboard sounds for your Mac"
  homepage "https://github.com/ded-furby/ruock"

  app "Ruock.app"
  binary "ruock-cli"

  caveats <<~EOS
    Launch: open -a Ruock
    CLI: ruock-cli
    Preview sounds: https://ded-furby.github.io/ruock-soundpacks/
  EOS

  postflight do
    system_command "xattr",
      args: ["-cr", "#{appdir}/Ruock.app"],
      sudo: false
  end
end
