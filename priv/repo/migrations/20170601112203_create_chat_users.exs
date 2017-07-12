# defmodule AwesomeApiV2.Repo.Migrations.CreateAwesomeApiV2.ChatUsers do
#   use Ecto.Migration

#   def change do
#     create table(:chat_users) do
#       add :chat_id, references(:chats, on_delete: :nothing)
#       add :user_id, references(:users, on_delete: :nothing)

#       add :unreaded,                   :boolean, default: true
#       add :can_read_prejoined_history, :boolean, default: true
#       add :admin,                      :boolean, default: false
#       add :status,                     :integer, default: 0

#       timestamps([{:inserted_at, :created_at}])
#     end

#   end
# end
