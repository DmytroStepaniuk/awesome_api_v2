defmodule AwesomeApiV2.Web.User do
  use AwesomeApiV2.Web, :model
  use Arc.Ecto.Schema

  # use AwesomeApiV2.Web.Decorators.UserDecorator

  # @decorate print()

  # def hi() do
  #   "hi"
  # end

  @_epoch :calendar.datetime_to_gregorian_seconds({ {1970, 1, 1}, {0, 0, 0} })

  schema "users" do
    has_many :messages,           AwesomeApiV2.Web.Message, foreign_key: :author_id
    has_many :chat_users,         AwesomeApiV2.Web.ChatUser
    has_many :chats,              through: [:chat_users, :chat]

    has_many :auth_tokens,        AwesomeApiV2.Web.AuthToken

    field :username,              :string
    field :email,                 :string
    field :first_name,            :string
    field :last_name,             :string
    field :password_digest,       :string
    field :password,              :string, virtual: true
    field :password_confirmation, :string, virtual: true
    field :online,                :boolean, default: false
    #
    # avatar
    #
    field :avatar_file_name,      :string
    field :avatar_content_type,   :string
    #
    # TODO: fixme :(
    #
    field :avatar_file_size,      :integer
    #
    # TODO: fixme :(
    #
    field :avatar_updated_at,     Ecto.DateTime

    # https://github.com/elixir-ecto/ecto/blob/v2.1.6/lib/ecto/schema.ex#L470
    timestamps([
      {:inserted_at, :created_at},
      {:updated_at,  :updated_at},
      {:type,        Ecto.DateTime}
    ])
  end

  #
  # do we need it?
  #
  def paperclip_hash do
    System.get_env "PAPERCLIP_HASH_SECRET"
  end

  def to_timestamp(datetime) do
    datetime
    |> Ecto.DateTime.to_erl
    |> :calendar.datetime_to_gregorian_seconds
    |> Kernel.-(@_epoch)
  end

  # def upload_changeset(model, params \\ :invalid) do
  #  model
  #    |> cast(params, [])
  #    |> cast_attachments(params, [:avatar_file_name])
  #    |> validate_required([:avatar_file_name])
  #  end
end

# import Ecto.Query

# r = AwesomeApiV2.Web.User |> where([users], users.id == ^1) |> preload([:chats]) |> AwesomeApiV2.Repo.one

# r = AwesomeApiV2.Web.User |> where([users], users.id == ^1) |> AwesomeApiV2.Repo.one

# r = AwesomeApiV2.Web.User |> where([users], users.id == ^1) |> AwesomeApiV2.Repo.one

# r = AwesomeApiV2.Web.User |> limit(1) |> AwesomeApiV2.Repo.one
