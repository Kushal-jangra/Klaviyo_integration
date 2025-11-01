# app/services/klaviyo_service.rb
class KlaviyoService
  include HTTParty
  base_uri "https://a.klaviyo.com/api"

  def self.create_profile(user)
    headers = {
      "Authorization" => "Klaviyo-API-Key #{ENV["KLAVIYO_API_KEY"]}",
      "Content-Type" => "application/json"
    }

    body = {
      data: {
        type: "profile",
        attributes: {
          email: user.email,
          first_name: user.name.split.first,
          phone_number: user.phone
        }
      }
    }.to_json

    post("/profiles/", body: body, headers: headers)
  end

  def self.track_event(user, event_name, properties = {})
  url = "/events/"

  headers = {
    "Authorization" => "Klaviyo-API-Key #{ENV["KLAVIYO_API_KEY"]}",
    "Content-Type" => "application/json"
  }

  body = {
    data: {
      type: "event",
      attributes: {
        profile: { email: user.email },
        metric: { name: event_name },
        properties: properties,
        time: Time.now.iso8601
      }
    }
  }.to_json

  post(url, body: body, headers: headers)
  end
end
