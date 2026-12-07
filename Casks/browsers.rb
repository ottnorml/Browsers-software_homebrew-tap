# typed: true
# frozen_string_literal: true

cask "browsers" do
  version "1.0.1"
  sha256 "425f90a3e38c6777a0dd5b5c2acfb80cffd7ae3beb2586a9b98dc38a8c6f0764"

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
