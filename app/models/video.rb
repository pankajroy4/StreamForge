# app/models/video.rb
class Video < ApplicationRecord
  enum :kind, { vod: 0, live: 1 }

  def signed_playback_url
    return playback_url if kind == "live"
    
    signer = CloudfrontUrlSigner.new
    signer.signed_url(uri_path)
  end

  def uri_path
    URI.parse(playback_url).path
  end
end
