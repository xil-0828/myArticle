json.extract! article, :id, :title, :body, :summary, :created_at, :updated_at
json.url article_url(article, format: :json)
