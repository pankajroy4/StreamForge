

# require 'aws-sdk-cloudfront'  # make sure the gem is installed

# key_pair_id = ENV['CLOUDFRONT_KEY_PAIR_ID']
# private_key_path = 'config/cloudfront_private_key.pem'
# cloudfront_url = ENV['CLOUDFRONT_URL'] # e.g. "https://d1i59qic3qp3p2.cloudfront.net"
# file_path = "/live_recordings/2025-05-22%2019-09-39.mp4"

# signer = Aws::CloudFront::UrlSigner.new(
#   key_pair_id: key_pair_id,
#   private_key_path: private_key_path
# )

# signed_url = signer.signed_url(
#   "#{cloudfront_url}#{file_path}",
#   expires: Time.now.to_i + 600 # 10 minutes from now
# )
# puts signed_url


# Video.create!(
#   title: "Recorded Match",
#   description: "From IVS recording",
#   kind: :vod,
#   playback_url: signed_url
# )






# # db/seeds.rb
# vod_file_path = "/live_recordings/2025-05-22%2019-09-39.mp4"
# signed_url = CloudfrontUrlSigner.new.signed_url(vod_file_path)

# Video.create!(
#   title: "Recorded Match",
#   description: "VOD from IVS",
#   kind: :vod,
#   playback_url: signed_url
# )
