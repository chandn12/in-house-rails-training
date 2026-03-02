class Book < ApplicationRecord
  include Discard::Model
  include PublicActivity::Model
  tracked owner: Proc.new { |controller, model| controller&.current_user }

  has_many :activities, as: :trackable, class_name: "PublicActivity::Activity", dependent: :destroy

  delegate :can?, :cannot?, to: :ability

  has_one_attached :cover
  has_one_attached :body

  validate :cover_format
  validates :name, :short_description, presence: true

  belongs_to :user
  has_and_belongs_to_many :genres

  scope :recent_first, -> { order(created_at: :desc) }

  def discardable?
    return false if discarded?
    true
  end

  def to_s
    name
  end

  def ability
    @ability ||= Ability.new(self)
  end

  def cover_format
    return unless cover.attached?

    unless cover.content_type.in?(%w[image/png image/jpeg])
      errors.add(:cover, "must be a PNG or JPG")
    end
  end
end
