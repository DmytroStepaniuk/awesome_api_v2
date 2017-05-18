defmodule AwesomeApiV2.User do
  use AwesomeApiV2.Web, :model

  schema "users" do
    field :username,            :string
    field :email,               :string
    field :first_name,          :string
    field :last_name,           :string
    field :password_digest,     :string
    field :password,            :string, virtual: true
    field :online,              :boolean, default: false
    field :avatar_file_name,    :string
    field :avatar_content_type, :string
    field :avatar_file_size,    :string
    field :avatar_updated_at,   :string

    timestamps([{:inserted_at,:created_at}])
  end
end
