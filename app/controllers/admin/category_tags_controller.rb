class Admin::CategoryTagsController < Admin::ApplicationController
  def index
    @category_tag = CategoryTag.new
    @category_tags = CategoryTag.all
  end

  def show
    @category_tag = CategoryTag.find(params[:id])
  end

  def create
    @category_tag = CategoryTag.new(category_tag_params)
    if @category_tag.save
      redirect_to admin_category_tags_path
    else
      Rails.logger.error @category_tag.errors.full_messages.inspect
      @category_tags = CategoryTag.all
      render :index, status: :unprocessable_entity
    end
  end

  def edit
    @category_tag = CategoryTag.find(params[:id])
  end

  def update
    @category_tag = CategoryTag.find(params[:id])

    if @category_tag.update(category_tag_params)
      redirect_to admin_category_tags_path, notice: "カテゴリタグ名を更新しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @category_tag = CategoryTag.find(params[:id])

    if @category_tag.id == 1
      redirect_to admin_category_tags_path, alert: "未分類タグは削除できません"
      return
    end

    CategoryTag.transaction do
      @category_tag.posts.update_all(category_tag_id: 1)
      @category_tag.destroy!
    end

    redirect_to admin_category_tags_path, notice: "カテゴリタグを削除しました"
  end

  private
  def category_tag_params
    params.require(:category_tag).permit(:name)
  end
end
