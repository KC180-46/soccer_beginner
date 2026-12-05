module TweetsHelper
  def find_youtube_url(youtube_url)
    return nil if youtube_url.blank?

    uri = URI.parse(youtube_url)

    if uri.host == "youtu.be"
      uri.path.delete("/")
    elsif uri.host&.include?("youtube.com")
      if uri.path == "/watch"
        URI.decode_www_form(uri.query.to_s).to_h["v"]
      else
        uri.path.split("/")[2]
      end
    end
  rescue URI::InvalidURIError
    nil
  end
end
