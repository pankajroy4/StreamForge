# app/controllers/streams_controller.rb
class StreamsController < ApplicationController
  def show
    channel_playback_url = ENV["IVS_CHANNEL_URL"] # e.g., https://abc123.channel.media.aws/live.m3u8

    signer = Aws::CloudFront::UrlSigner.new(
      key_pair_id: ENV['CLOUDFRONT_KEY_PAIR_ID'],
      private_key_path: Rails.root.join('config/cloudfront_private_key.pem')
    )

    signed_url = signer.signed_url(
      url: channel_playback_url,
      expires: 10.minutes.from_now.to_i
    )

    render json: { playback_url: signed_url }
  end
end
