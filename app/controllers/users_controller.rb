class UsersController < ApplicationController
  def show
    @user = User.find(params[:id])
    @tags = Tag.all.map { |tag| { name: tag.name, count: tag.tweets.count } }
  end
end