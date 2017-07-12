# defmodule AwesomeApiV2.Repo.Migrations.CreateUser do
#   use Ecto.Migration

#   def change do
#     create table(:users) do
#       add :username,            :string
#       add :email,               :string
#       add :first_name,          :string
#       add :last_name,           :string
#       add :password_digest,     :string
#       add :online,              :boolean, default: true
#       add :avatar_file_name,    :string
#       add :avatar_content_type, :string
#       add :avatar_file_size,    :string
#       add :avatar_updated_at,   :string
#       add :facebook_id,         :string

#       timestamps([{:inserted_at, :created_at}])
#     end

#     create unique_index(:users, [:email])
#   end
# end
