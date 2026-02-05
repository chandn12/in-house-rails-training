class Book < ApplicationRecord
  include Discard::Model
  include PublicActivity::Model
  tracked

  has_one_attached :cover
  has_one_attached :body

  validate :cover_format
  validates :name, :short_description, presence: true

  belongs_to :user
  has_and_belongs_to_many :genres

  def discardable?
    true
  end

  def cover_format
    return unless cover.attached?

    unless cover.content_type.in?(%w[image/png image/jpeg])
      errors.add(:cover, "must be a PNG or JPG")
    end
  end
end
