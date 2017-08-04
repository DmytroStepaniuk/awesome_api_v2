defmodule AwesomeApiV2.Web.Message do
  use AwesomeApiV2.Web, :model
  use Arc.Ecto.Schema

  # @before_compile @on_definition @after_compile

  schema "messages" do
    belongs_to :chat,           AwesomeApiV2.Web.User
    belongs_to :author,         AwesomeApiV2.Web.User

    has_many :message_users,    AwesomeApiV2.Web.MessageUser

    field :kind,                :integer, default: 0
    field :system_message_kind, :integer
    field :text,                :string

    timestamps([
      {:inserted_at, :created_at},
      {:updated_at,  :updated_at}
    ])
  end

  @doc """
  Builds a changeset based on the `struct` and `params`.
  """
  def changeset(params \\ %{}) do
    %AwesomeApiV2.Web.Message{}
      |> cast(params, [:text])
  end
end
