class Public::PostLikesController < ApplicationController
  def create
    post = Post.find(params[:post_id])
    post_like = Current.user.post_likes.new(post_id: post.id)
    post_like.save
    redirect_back fallback_location: root_path
  end

  def destroy
    post = Post.find(params[:post_id])
    post_like = Current.user.post_likes.find_by!(post_id: post.id)
    post_like.destroy
    redirect_back fallback_location: root_path
  end
end
