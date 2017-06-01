defmodule AwesomeApiV2.Web.Chat do
  use AwesomeApiV2.Web, :model
  use Arc.Ecto.Schema

  schema "chats" do
    field :last_message_at, Ecto.DateTime
    field :name,            :string
    field :private,         :boolean, default: false

    timestamps([{:inserted_at, :created_at}])
  end
end
