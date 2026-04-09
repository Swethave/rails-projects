class Book < ApplicationRecord
  has_many :borrows, dependent: :destroy
end