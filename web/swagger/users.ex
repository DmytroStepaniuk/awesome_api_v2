defmodule Users do
  use PhoenixSwagger

  swagger_path :index do
    get           "/phoenix/api/users"
    description   "List of users"
    response 200, "Success"
  end
end
