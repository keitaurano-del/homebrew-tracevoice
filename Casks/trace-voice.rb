cask "trace-voice" do
  version "0.1.26"
  sha256 :no_check

  url "https://traceforai.com/download/mac?v=#{version}"
  name "Trace Voice"
  desc "AI voice input that turns speech into finished writing"
  homepage "https://traceforai.com/"

  livecheck do
    url "https://traceforai.com/desktop/mac/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sonoma

  app "TraceVoice.app"

  uninstall quit: "com.traceforai.voice.mac"

  zap trash: [
    "~/Library/Application Support/TraceVoice",
    "~/Library/Caches/com.traceforai.voice.mac",
    "~/Library/HTTPStorages/com.traceforai.voice.mac",
    "~/Library/Preferences/com.traceforai.voice.mac.plist",
    "~/Library/Saved Application State/com.traceforai.voice.mac.savedState",
  ]
end
