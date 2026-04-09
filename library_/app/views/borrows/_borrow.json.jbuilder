json.extract! borrow, :id, :book_id, :member_id, :issued_on, :return_date, :created_at, :updated_at
json.url borrow_url(borrow, format: :json)
