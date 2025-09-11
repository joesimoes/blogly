require_relative 'auth_payload_type'
require_relative 'user_type'

module Types
  class MutationType < GraphQL::Schema::Object
    field :signup, Types::AuthPayloadType, null: false do
      argument :name, String, required: true
      argument :email, String, required: true
      argument :password, String, required: true
    end

    field :login, Types::AuthPayloadType, null: false do
      argument :email, String, required: true
      argument :password, String, required: true
    end

    field :create_post, Types::PostType, null: false do
      argument :title, String, required: true
      argument :body, String, required: true
    end

    def signup(name:, email:, password:)
      user = User.create!(name: name, 
                          email: email, 
                          password_digest: BCrypt::Password.create(password))

      token = JwtHelper.encode_token(user_id: user.id)
      { user: user, token: token }
    end

    def login(email:, password:)
      user = User.find_by(email: email)
      raise GraphQL::ExecutionError, "Invalid credentials" unless user

      if BCrypt::Password.new(user.password_digest) == password
        token = JwtHelper.encode_token(user_id: user.id)
        { user: user, token: token }
      else
        raise GraphQL::ExecutionError, "Invalid credentials"
      end
    end

    def create_post(title:, body:)
      user = context[:current_user]
      raise GraphQL::ExecutionError, "Not logged in " unless user 

      Post.create!(user_id: user.id, title: title, body: body)
    end
  end
end
