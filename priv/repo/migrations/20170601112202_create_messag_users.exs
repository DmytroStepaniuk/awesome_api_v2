# defmodule AwesomeApiV2.Repo.Migrations.CreateAwesomeApiV2.MessageUsers do
#   use Ecto.Migration

#   def change do
#     create table(:message_users) do
#       add :message_id, references(:messages, on_delete: :nothing)
#       add :user_id,    references(:users, on_delete: :nothing)

#       add :deleted, :boolean, default: false

#       add :status,  :integer, default: 0

#       timestamps([{:inserted_at, :created_at}])
#     end

#   end
# end
