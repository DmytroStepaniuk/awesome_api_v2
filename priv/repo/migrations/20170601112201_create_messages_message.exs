# defmodule AwesomeApiV2.Repo.Migrations.CreateAwesomeApiV2.Message do
#   use Ecto.Migration

#   def change do
#     create table(:messages) do
#       add :chat_id,   references(:chats, on_delete: :nothing)
#       add :author_id, references(:users, on_delete: :nothing)

#       add :text, :string

#       add :kind, :integer
#       add :system_message_kind, :integer

#       timestamps([{:inserted_at, :created_at}])
#     end

#   end
# end
