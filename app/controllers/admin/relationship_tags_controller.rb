class Admin::RelationshipTagsController < Admin::ApplicationController

  def index
    @relationship_tag = RelationshipTag.new
    @relationship_tags = RelationshipTag.all
  end

  def create
    @relationship_tag = RelationshipTag.new(relationship_tag_params)
    if @relationship_tag.save
      redirect_to admin_relationship_tags_path
    else
      Rails.logger.error @relationship_tag.errors.full_messages.inspect
      @relationship_tags = RelationshipTag.all
      render :index, status: :unprocessable_entity
    end
  end

  def show
        @relationship_tag = RelationshipTag.find(params[:id])
  end

  def edit
    @relationship_tag = RelationshipTag.find(params[:id])
  end

  def update
    @relationship_tag = RelationshipTag.find(params[:id])

    if @relationship_tag.update(relationship_tag_params)
      redirect_to admin_relationship_tags_path, notice: "関係タグ名を更新しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
  end

  private
  def relationship_tag_params
    params.require(:relationship_tag).permit(:name)
  end
end