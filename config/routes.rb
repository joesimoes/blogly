class Routes < Sinatra::Base
  require "./helpers/authentication_helpers"

  helpers AuthenticationHelpers

  set :views, File.expand_path("../views", __dir__)

  get "/" do
    erb :index
  end

  get "/posts" do
    authenticate!
    "Signed in as #{current_user.email}"
  end

  get "/login" do
    erb :login
  end

  post "/login" do
    user = User.find_by(email: params[:email])
    if user && user.authenticate(params[:password])
      session[:user_id] = user.id
      redirect "/posts"
    else
      "Invalid credentials"
      erb :"home/index"
    end
  end

  get "/logout" do
    session.clear
    redirect "/"
  end

  post "/signup" do
    user = User.new(name: params[:name], email: params[:email], password: params[:password])
    if user.save
      session[:user_id] = user.id
      redirect "/posts"
    else
      @error = "Could not create an account"
      erb :"users/signup"
    end
  end
end
