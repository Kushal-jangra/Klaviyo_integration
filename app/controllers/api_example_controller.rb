require "httparty"

class ApiExampleController < ApplicationController
  def index
    url = "https://reqres.in/api/users"

    # pretend we have an API key (this simulates what you’ll do with Klaviyo)
    headers = {
      "Authorization" => "Bearer FAKE_API_KEY_12345",
      "Content-Type" => "application/json"
    }

    # add query params (like ?page=2)
    query = { page: 2 }

    response = HTTParty.get(url, headers: headers, query: query)

    if response.success?
      @users = response.parsed_response["data"]
    else
      @users = []
      flash[:alert] = "Failed to fetch API data!"
    end
  end
end
