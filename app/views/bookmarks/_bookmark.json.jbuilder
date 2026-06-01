json.extract! bookmark, :id, :title, :url, :description, :category_id, :created_at, :updated_at
json.url bookmark_url(bookmark, format: :json)
