# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# Xóa dữ liệu cũ để tránh trùng lặp
Bookmark.destroy_all
Category.destroy_all

# Lấy user đầu tiên (đảm bảo bạn đã có ít nhất 1 tài khoản đăng ký)
user = User.first

if user
  # Tạo các danh mục (Categories)
  work = user.categories.create!(name: "Công việc")
  learn = user.categories.create!(name: "Học tập")
  fun = user.categories.create!(name: "Giải trí")

  # Tạo các bookmark mẫu
  user.bookmarks.create!(title: "Google", url: "https://www.google.com", category: work, description: "Công cụ tìm kiếm")
  user.bookmarks.create!(title: "Rails Guides", url: "https://guides.rubyonrails.org/", category: learn, description: "Tài liệu chính thức của Rails")
  user.bookmarks.create!(title: "YouTube", url: "https://www.youtube.com", category: fun, description: "Xem video giải trí")
  user.bookmarks.create!(title: "GitHub", url: "https://github.com", category: work, description: "Nơi lưu trữ mã nguồn")

  puts "Đã tạo xong dữ liệu mẫu!"
else
  puts "Bạn cần đăng ký ít nhất 1 tài khoản trước khi chạy seed!"
end
