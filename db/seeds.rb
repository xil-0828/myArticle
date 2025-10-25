# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Article.destroy_all
Article.create!([
  { title: "はじめての投稿", body: "これは最初のサンプル記事です。" },
  { title: "Rails入門", body: "scaffoldを使ってCRUDを作成しました。" },
  { title: "Bootstrap導入済み", body: "見た目がきれいになりました。" },
  { title: "4つ目の記事", body: "Seed機能で一括登録できました！" },
  { title: "5つ目のテスト投稿", body: "本文を長めにして表示テストをします。" }
])
puts "記事を #{Article.count} 件作成しました。"
