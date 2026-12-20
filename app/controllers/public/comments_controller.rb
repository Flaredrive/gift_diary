class Public::CommentsController < ApplicationController
  def create
    @post = Post.find(params[:post_id])
    @comment = Current.user.comments.new(comment_params)
    @comment.post = @post

    if @comment.save
      redirect_to post_path(@post)
    else
      Rails.logger.debug(@comment.errors.full_messages)
      render "public/posts/show", status: :unprocessable_entity
    end
  end

  def edit
    @post = Post.find(params[:post_id])
    @comment = Comment.find(params[:id])
  end

  def update
    @post = Post.find(params[:post_id])
    @comment = Comment.find(params[:id])

    if @comment.update(comment_params)
      redirect_to post_path(@post), notice: "コメントを更新しました。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    comment = Comment.find(params[:id])
    post = comment.post
    comment.destroy
    redirect_to post_path(post)
  end

  private
  def comment_params
    params.require(:comment).permit(:body, :relationship_tag_id, :gender_tag_id, :rating, :month)
  end
end
