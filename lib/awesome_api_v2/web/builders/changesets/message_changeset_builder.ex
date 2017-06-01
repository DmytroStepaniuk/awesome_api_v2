defmodule AwesomeApiV2.Web.Builders.Changesets.MessageChangesetBuilder do
  alias AwesomeApiV2.Web.Message

  def build(params \\ %{}) do
    %Message{}
      |> Ecto.Changeset.cast(params, [:text, :author_id])
  end
end
