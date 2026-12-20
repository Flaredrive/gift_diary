class Public::PostsController < ApplicationController
  allow_unauthenticated_access only: [:index, :show]

  def new
    @post = Post.new(category_tag_id: 1)
  end

  def index
    posts = Post.all

    if params[:q].present?
      posts = posts.where("posts.name LIKE ?", "%#{params[:q]}%")
    end

    if params[:category_tag_id].present?
      posts = posts.where(category_tag_id: params[:category_tag_id])
    end

    comment_conditions = {}

    if params[:relationship_tag_id].present?
      comment_conditions[:relationship_tag_id] = params[:relationship_tag_id]
    end

    if params[:gender_tag_id].present?
      comment_conditions[:gender_tag_id] = params[:gender_tag_id]
    end

    if params[:month].present?
      comment_conditions[:month] = params[:month]
    end

    if comment_conditions.present?
      matching_post_ids = Comment.where(comment_conditions).select(:post_id)
      posts = posts.where(id: matching_post_ids)
    end

    @posts =
      case params[:sort]
      when "rating"
        posts.left_joins(:comments)
             .group("posts.id")
             .order(Arel.sql("AVG(comments.rating) DESC"))
      when "comments"
        posts.left_joins(:comments)
             .group("posts.id")
             .order(Arel.sql("COUNT(comments.id) DESC"))
      when "likes"
        posts.left_joins(:post_likes)
             .group("posts.id")
             .order(Arel.sql("COUNT(post_likes.id) DESC"))
      else
        posts.order(created_at: :desc)
      end
  end

  def show
    @post = Post.find(params[:id])
    @user = @post.user
    @comment = Comment.new(relationship_tag_id: 1, gender_tag_id: 1)
    comments = @post.comments
    comment_conditions = {}

    if params[:relationship_tag_id].present?
      comment_conditions[:relationship_tag_id] = params[:relationship_tag_id]
    end

    if params[:gender_tag_id].present?
      comment_conditions[:gender_tag_id] = params[:gender_tag_id]
    end

    if params[:month].present?
      comment_conditions[:month] = params[:month]
    end

    if comment_conditions.present?
      comments = comments.where(comment_conditions)
    end

    @comments =
      case params[:comment_sort]
      when "likes"
        comments.left_joins(:comment_likes)
                .group("comments.id")
                .order(Arel.sql("COUNT(comment_likes.id) DESC"))
      when "rating"
        comments.order(rating: :desc)
      else
        comments.order(created_at: :desc)
      end
  end

  def create
    @post = Post.new(post_params)
    @post.user_id = Current.user.id
    if @post.save
      flash[:notice] = "投稿できました！続けてコメントしましょう！"
      redirect_to post_path(@post)
    else
      Rails.logger.error @post.errors.full_messages.inspect
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @post = Post.find(params[:id])
    if @post.user != Current.user
      redirect_to posts_path
    end
  end

  def update
    @post = Post.find(params[:id])
    if @post.user != Current.user
      redirect_to posts_path
    end

    if @post.update(post_params)
      redirect_to post_path(@post)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    post = Post.find(params[:id])
    user = post.user
    post.destroy
    redirect_to user_path(user)
  end

  private
  def post_params
    params.require(:post).permit(:name, :image, :category_tag_id)
  end
end
