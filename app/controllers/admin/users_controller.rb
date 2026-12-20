class Admin::UsersController < Admin::ApplicationController
  def index
    @users = User.all
  end

  def show
    @user = User.find(params[:id])
    @posts = @user.posts
  end

  def edit
    @user = User.find(params[:id])
  end

  def update
  end

  def withdraw
    user = User.find(params[:id])
    if user.update(is_active: false)
      redirect_to admin_user_path(user), notice: "退会処理が完了しました。"
    else
      redirect_to admin_user_path(user), alert: "退会処理に失敗しました。"
    end
  end

  def reactive
    user = User.find(params[:id])
    if user.update(is_active: true)
      redirect_to admin_user_path(user), notice: "このユーザーをアクティブにしました。"
    else
      redirect_to admin_user_path(user), alert: "アクティブ化に失敗しました。"
    end
  end

end
