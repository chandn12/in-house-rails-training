class Book < ApplicationRecord
  has_one_attached :cover
  has_one_attached :body

  belongs_to :user
  has_and_belongs_to_many :genres

  include Discard::Model

  def discardable?
    true
  end
end
