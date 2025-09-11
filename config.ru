require_relative "config/environment"
require_relative "app"
require "rack/cors"

use Rack::Cors do
  allow do
    origins 'http://localhost:5173'
    resource '*',
      headers: :any,
      methods: [:get, :post, :options],
      credentials: true
  end
end

run Blogly
