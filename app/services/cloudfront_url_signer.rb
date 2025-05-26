# app/services/cloudfront_url_signer.rb
require 'aws-sdk-cloudfront'

class CloudfrontUrlSigner
  def initialize
    @signer = Aws::CloudFront::UrlSigner.new(
      key_pair_id: ENV['CLOUDFRONT_KEY_PAIR_ID'],
      private_key_path: ENV['CLOUDFRONT_PRIVATE_KEY_PATH']
    )
  end

  def signed_url(path, expires_in: 10.minutes)
    cloudfront_url = ENV['CLOUDFRONT_URL']
    full_url = "#{cloudfront_url}#{path}"
    @signer.signed_url(full_url, expires: Time.now.to_i + expires_in.to_i)
  end
end
