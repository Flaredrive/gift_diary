class Post < ApplicationRecord
  has_one_attached :image

  has_many :comments, dependent: :destroy
  has_many :post_likes, dependent: :destroy
  belongs_to :user
  belongs_to :category_tag

  validates :name, presence: true
  validates :image, presence: true

  def liked_by?(user)
    post_likes.exists?(user_id: user.id)
  end

end