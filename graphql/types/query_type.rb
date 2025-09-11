require_relative "user_type"
require_relative "post_type"

module Types
  class QueryType < GraphQL::Schema::Object
    field :current_user, Types::UserType, null: true
    field :posts, [Types::PostType], null: false
    field :post, Types::PostType, null: false do
      argument :id, ID, required: true
    end

    def current_user
      context[:current_user]
    end

    def posts
      Post.all.order(created_at: :desc)
    end

    def post(id:)
      Post.find(id)
    end
  end
end
