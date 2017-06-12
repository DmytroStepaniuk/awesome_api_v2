defmodule AwesomeApiV2.Web.User do
  use AwesomeApiV2.Web, :model
  use Arc.Ecto.Schema

  schema "users" do
    has_many :messages,           AwesomeApiV2.Web.Message, foreign_key: :author_id
    has_many :chat_users,         AwesomeApiV2.Web.ChatUser
    has_many :chats,              through: [:chat_users, :chat]


    field :username,              :string
    field :email,                 :string
    field :first_name,            :string
    field :last_name,             :string
    field :password_digest,       :string
    field :password,              :string, virtual: true
    field :password_confirmation, :string, virtual: true
    field :online,                :boolean, default: false
    field :avatar_file_name,      AwesomeApiV2.Web.Avatar.Type
    field :avatar_content_type,   :string
    field :avatar_file_size,      :string
    field :avatar_updated_at,     :string

    # timestamps([{:inserted_at, :created_at}])
  end

  def upload_changeset(model, params \\ :invalid) do
   model
     |> cast(params, [])
     |> cast_attachments(params, [:avatar_file_name])
     |> validate_required([:avatar_file_name])
   end
end

# r = AwesomeApiV2.Web.User |> where([users], users.id == ^1) |> preload([:chats]) |> AwesomeApiV2.Repo.one
