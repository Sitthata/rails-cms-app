json.extract! video, :id, :title, :content, :file, :created_at, :updated_at
json.url video_url(video, format: :json)
