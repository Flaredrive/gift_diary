class Admin::CommentsController < Admin::ApplicationController
  def index
    @comments = Comment.order(created_at: :desc)
  end

  def edit
    @post = Post.find(params[:post_id])
    @comment = Comment.find(params[:id])
  end


  def update
    @post = Post.find(params[:post_id])
    @comment = Comment.find(params[:id])

    if @comment.update(comment_params)
      redirect_to admin_post_path(@post), notice: "コメントを更新しました。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    comment = Comment.find(params[:id])
    post = comment.post
    comment.destroy
    redirect_to admin_post_path(post)
  end

  private
  def comment_params
    params.require(:comment).permit(:body, :relationship_tag_id, :gender_tag_id, :rating)
  end
end
