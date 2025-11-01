require 'rails_helper'

RSpec.describe KlaviyoService, type: :service do
  it "creates a profile successfully" do
    user = User.new(name: "Test User", email: "test@example.com", phone: "1234567890")
    response = KlaviyoService.create_profile(user)
    expect([ 200, 201 ]).to include(response.code)
  end
end
