class News < ApplicationRecord
  has_one :content, as: :contentable, dependent: :destroy
end
