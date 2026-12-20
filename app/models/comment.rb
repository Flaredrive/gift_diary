class Comment < ApplicationRecord
  has_many :comment_likes, dependent: :destroy
  belongs_to :user
  belongs_to :post
  belongs_to :relationship_tag, optional: true
  belongs_to :gender_tag, optional: true

  attribute :month, :integer, default: 13
  attribute :rating, :integer

  validates :body, presence: true

  def liked_by?(user)
    comment_likes.exists?(user_id: user.id)
  end
end
