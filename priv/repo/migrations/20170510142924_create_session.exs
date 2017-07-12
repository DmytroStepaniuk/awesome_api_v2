# defmodule AwesomeApiV2.Repo.Migrations.CreateSession do
#   use Ecto.Migration

#   def change do
#     create table(:auth_tokens) do
#       add :value, :string
#       add :user_id, references(:users, on_delete: :nothing)
#       add :online, :boolean
#       add :push_token, :string

#       timestamps()
#     end

#     create index(:auth_tokens, [:user_id])

#     create index(:auth_tokens, [:value])
#   end
# end
