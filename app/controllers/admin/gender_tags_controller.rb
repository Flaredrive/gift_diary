class Admin::GenderTagsController < Admin::ApplicationController
  
  def index
    @gender_tag = GenderTag.new
    @gender_tags = GenderTag.all
  end

  def create
    @gender_tag = GenderTag.new(gender_tag_params)
    if @gender_tag.save
      redirect_to admin_gender_tags_path
    else
      Rails.logger.error @gender_tag.errors.full_messages.inspect
      @gender_tags = GenderTag.all
      render :index, status: :unprocessable_entity
    end
  end

  def show
    @gender_tag = GenderTag.find(params[:id])
  end

  def edit
    @gender_tag = GenderTag.find(params[:id])
  end

  def update
    @gender_tag = GenderTag.find(params[:id])

    if @gender_tag.update(gender_tag_params)
      redirect_to admin_gender_tags_path, notice: "関係タグ名を更新しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
  end

  private
  def gender_tag_params
    params.require(:gender_tag).permit(:name)
  end
end