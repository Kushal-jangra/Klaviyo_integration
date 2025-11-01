class User < ApplicationRecord
  after_create :sync_with_klaviyo

  def sync_with_klaviyo
    KlaviyoService.create_profile(self)
  end
end
