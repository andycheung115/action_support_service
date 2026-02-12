class TweetsController < ApplicationController
  before_action :authenticate_user!, only: [:new, :create, :edit, :update, :destroy]

  def index
    # 1. まずは全件取得
    @tweets = Tweet.all

    # 2. タグ検索パラメータがあれば絞り込む
    if params[:tag_ids].present?
      @tweets = @tweets.joins(:tags).where(tags: { name: params[:tag_ids] }).distinct
    end

    # 3. 新しい順に並べる
    @tweets = @tweets.order(created_at: :desc)
  end

  def show 
    @tweet = Tweet.find(params[:id])
  end
  
  def new
    @tweet = Tweet.new
  end

  def create
    @tweet = Tweet.new(tweet_params)
    @tweet.user_id = current_user.id
    
    if @tweet.save
      redirect_to tweets_path
    else
      render :new
    end
  end

  def edit
    @tweet = Tweet.find(params[:id])
  end
 
  def update
    @tweet = Tweet.find(params[:id])
    if @tweet.update(tweet_params)
      redirect_to tweet_path(@tweet.id)
    else
      render :edit
    end
  end

  def destroy
    tweet = Tweet.find(params[:id])
    if tweet.user_id == current_user.id
      tweet.destroy
      redirect_to tweets_path, notice: "削除しました"
    else
      redirect_to tweets_path, alert: "権限がありません"
    end
  end

  private

  def tweet_params
    params.require(:tweet).permit(:first_step, :reason, tag_ids: [])
  end
end