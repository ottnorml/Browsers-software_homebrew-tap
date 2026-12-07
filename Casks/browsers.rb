# typed: true
# frozen_string_literal: true

cask "browsers" do
  version "1.0.2"
  sha256 "aac0a9b1a2c9579249365a7c30681e6648ae666f07b16b980adf2e08b4ce5220"

  url "https://github.com/Browsers-software/browsers/releases/download/#{version}/browsers_mac.tar.gz"
  name "Browsers"
  desc "Open the right browser at the right time"
  homepage "https://browsers.software/"

  depends_on :macos

  app "Browsers.app"

  uninstall quit: "software.Browsers"

  zap trash: [
    "~/Library/Application Support/software.Browsers",
    "~/Library/Caches/software.Browsers",
    "~/Library/Logs/software.Browsers",
  ]
end
