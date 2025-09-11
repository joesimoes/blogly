require "./models/user"
require "./config/routes"
require "./graphql/schema.rb"
require "graphql"
require 'faye/websocket'
require 'thread'

set :database_file, "database.yml"
enable :sessions
set :session_secret, "super_secret_key"

class Blogly < Sinatra::Base
  use Routes
  helpers JwtHelper

  $clients ||= []
  $clients_mutex ||= Mutex.new

  post "/graphql" do
    request_payload = JSON.parse(request.body.read)

    result = BloglySchema.execute(
      request_payload["query"],
      variables: request_payload["variables"],
      context: {
        current_user: current_user,
        encode_token: ->(payload) { JwtHelper.encode(payload) }
      }
    )

    if request_payload["query"].include?("createPost") && result["data"] && result["data"]["createPost"]
      post_data = result["data"]["createPost"]
      broadcast_new_post(post_data)
    end

    content_type :json
    result.to_json
  end

  get "/ws" do
    if Faye::WebSocket.websocket?(env)
      ws = Faye::WebSocket.new(env)

      ws.on :open do |_|
        $clients_mutex.synchronize { $clients << ws }
      end

      ws.on :close do |_|
        $clients_mutex.synchronize { $clients.delete(ws) }
        ws = nil
      end

      ws.rack_response
    else
      status 426
      body "WebSocket required"
    end
  end

  def broadcast_new_post(post_data)
    message = post_data.to_json
    $clients_mutex.synchronize do
      $clients.each { |client| client.send(message) }
    end
  end
end

