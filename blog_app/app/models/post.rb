class Post < ApplicationRecord
  belongs_to :user
  has_many :comments, dependent: :destroy

  has_many :post_tags
  has_many :tags, through: :post_tags

  has_many :post_categories
  has_many :categories, through: :post_categories

  has_rich_text :content
end
