class Member < ApplicationRecord
  has_many :borrows, dependent: :destroy
end
