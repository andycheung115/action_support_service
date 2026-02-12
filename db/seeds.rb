# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# すでにあるタグに「習慣」「挑戦」「癒し」を追加
tags = ['勉強', '旅行', '不安', '趣味', '仕事', '習慣', '挑戦', '癒し']

tags.each do |tag_name|
  Tag.find_or_create_by!(name: tag_name)
end

puts "タグの作成が完了しました！"