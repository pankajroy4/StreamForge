class VideosController < ApplicationController
  def index
    s3 = Aws::S3::Client.new
    bucket = ENV["AWS_BUCKET_NAME"]
    prefix = "live_recordings/"
    max_keys = 5

    continuation_token = params[:continuation_token]
    response = s3.list_objects_v2( bucket: bucket, prefix: prefix, max_keys: max_keys, continuation_token: continuation_token)
    video_files = response.contents.select { |obj| obj.key.ends_with?(".mp4", ".mkv") }

    @videos = video_files.map do |video|
      thumbnail_key = video.key.sub(/\.mp4$/, ".jpg")

      thumbnail_url = begin
          CloudfrontUrlSigner.new.signed_url("/#{URI.encode_www_form_component(thumbnail_key)}")
        rescue Aws::S3::Errors::NoSuchKey
          nil
        end

      {
        filename: File.basename(video.key),
        key: video.key,
        # url: CloudfrontUrlSigner.new.signed_url("/#{URI.encode_www_form_component(video.key)}"),
        thumbnail_url: thumbnail_url,
        size: video.size,
        created_at: video.last_modified,
      }
    end
    @next_token = response.next_continuation_token

    respond_to do |format|
      format.html
      format.json do
        render json: { videos: @videos, next_token: response.next_continuation_token }
      end
    end
  end

  def show
    key = params[:key]
    thumbnail_key = key.sub(/\.mp4$/, ".jpg")

    @video = {
      key: key,
      url: CloudfrontUrlSigner.new.signed_url("/#{URI.encode_www_form_component(key)}"),
      thumbnail_url: CloudfrontUrlSigner.new.signed_url(thumbnail_key),
      filename: File.basename(key),
    }
  end
end
