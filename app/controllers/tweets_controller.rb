class TweetsController < ApplicationController
    before_action :authenticate_user!, only: [:new, :create]
  # 投稿一覧
  def index
    if params[:search] == nil
        @tweets= Tweet.all
      elsif params[:search] == ''
        @tweets= Tweet.all
      else
        #部分検索
        @tweets = Tweet.where("body LIKE ? ",'%' + params[:search] + '%')
      end
  end

  # 新規投稿フォーム
  def new
    @tweet = Tweet.new(start_time: params[:start_time])
  end

  # 投稿の保存
  def create
    @tweet = Tweet.new(tweet_params)
    @tweet.user_id = current_user.id

    if @tweet.save
      redirect_to @tweet, notice: "投稿しました！"
    else
      render :new, status: :unprocessable_entity
    end
  end

  # 投稿詳細
  def show
    @tweet = Tweet.find(params[:id])
  end

  # 編集フォーム
  def edit
    @tweet = Tweet.find(params[:id])
  end

  # 投稿の更新
  def update
    @tweet = Tweet.find(params[:id])

    if @tweet.update(tweet_params)
      redirect_to @tweet, notice: "投稿を更新しました！"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # 投稿の削除
  def destroy
    @tweet = Tweet.find(params[:id])

    @comments = @tweet.comments
        @comment = Comment.new
    @tweet.destroy

    redirect_to tweets_path, notice: "投稿を削除しました！"
  end


  private

  def tweet_params
    params.require(:tweet).permit(:body, :start_time)
  end
end

