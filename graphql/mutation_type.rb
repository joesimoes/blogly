module Types
  class MutationType < GraphQL::Schema::Object
    field :signup, String, null: false do
      argument :name, String
      argument :email, String
      argument :password, String
    end

    field :login, String, null: false do
      argument :email, String
      argument :password, String
    end

    def signup(name:, email:)
      user = User.create!(name: name, email: email, password: password)
      context[:encode_token].call({user_id: user.id})
    end

    def login(email:, password:)
      user = User.find_by(email: email)
      if user&.authenticate(password)
        context[:encode_token].call({user_id: user.id})
      else
        raise GraphQL::ExecutionError, "Invalid credentials"
      end
    end
  end
end
