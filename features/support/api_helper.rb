module ApiHelper
  include Rack::Test::Methods
  include FactoryBot::Syntax::Methods
  require 'devise/jwt/test_helpers'

  def app
    Rails.application
  end
end

World(ApiHelper)
