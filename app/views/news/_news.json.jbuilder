json.extract! news, :id, :title, :content, :reference, :created_at, :updated_at
json.url news_url(news, format: :json)
