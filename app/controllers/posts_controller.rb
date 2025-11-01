# app/controllers/posts_controller.rb
require "httparty"

class PostsController < ApplicationController
  def index
    response = HTTParty.get("https://jsonplaceholder.typicode.com/posts")

    if response.success?
      @posts = JSON.parse(response.body)
    else
      @posts = []
      flash[:alert] = "Failed to fetch API data!"
    end
  end
end
