require "httparty"

class KlaviyoController < ApplicationController
  def index
    url = "https://a.klaviyo.com/api/profiles/"

    headers = {
      "Authorization" => "Klaviyo-API-Key #{ENV['KLAVIYO_API_KEY']}",
      "accept" => "application/json",
      "revision" => "2024-06-15"
    }

    response = HTTParty.get(url, headers: headers)
    puts "Response code: #{response.code}"
    puts "Response body: #{response.body}"

    if response.success?
      @profiles = response.parsed_response["data"]
    else
      @profiles = []
      flash[:alert] = "Failed to fetch profiles!"
    end
  end

  def create_profile
    url = "https://a.klaviyo.com/api/profiles/"

    body = {
      data: {
        type: "profile",
        attributes: {
          email: "testuser@example.com",
          first_name: "Kushal",
          last_name: "Jangra",
          phone_number: "+911234567890"
        }
      }
    }.to_json

    headers = {
      "Authorization" => "Klaviyo-API-Key #{ENV['KLAVIYO_API_KEY']}",
      "Content-Type" => "application/json",
      "revision" => "2024-06-15"
    }

    response = HTTParty.post(url, body: body, headers: headers)
    puts "Response code: #{response.code}"
    puts "Response body: #{response.body}"

    if response.success?
      flash[:notice] = "Profile created successfully!"
    else
      flash[:alert] = "Failed to create profile! #{response.body}"
    end

    redirect_to root_path
  end
end
