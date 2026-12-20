class Public::CommentLikesController < ApplicationController
  def create
    comment = Comment.find(params[:comment_id])
    comment_like = Current.user.comment_likes.new(comment: comment)
    comment_like.save
    redirect_back fallback_location: root_path
  end

  def destroy
    comment = Comment.find(params[:comment_id])
    comment_like = Current.user.comment_likes.find_by!(comment_id: comment.id)
    comment_like.destroy
    redirect_back fallback_location: root_path
  end
end