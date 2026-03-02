class Activity < PublicActivity::Activity
  belongs_to :trackable, -> { with_discarded }, polymorphic: true
  belongs_to :owner, polymorphic: true
end
