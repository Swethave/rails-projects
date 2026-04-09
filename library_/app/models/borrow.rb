class Borrow < ApplicationRecord
  belongs_to :book
  belongs_to :member
  validates :member_id, :issued_on, :return_date, presence: true
end
