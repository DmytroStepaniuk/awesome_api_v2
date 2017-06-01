defmodule AwesomeApiV2.Web.Chat do
  use AwesomeApiV2.Web, :model
  use Arc.Ecto.Schema

  schema "chats" do
    has_many :chat_users,   AwesomeApiV2.Web.ChatUser
    has_many :users,        through: [:chat_users, :user]

    field :last_message_at, Ecto.DateTime
    field :name,            :string
    field :private,         :boolean, default: false

    timestamps([{:inserted_at, :created_at}])
  end
end


# m = AwesomeApiV2.Web.Chat |> where([chats], chats.id == ^2) |> preload([chat_users: :users]) |> AwesomeApiV2.Repo.one
