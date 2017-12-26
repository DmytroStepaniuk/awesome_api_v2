defmodule AwesomeApiV2.Web.User.Avatar do
  use Arc.Definition
  import Logger

  # @acl :public_read_write

  def acl(:original, _), do: :public_read
  def acl(:medium, _),   do: :public_read
  def acl(:thumb,    _), do: :public_read

  @versions [:original, :medium, :thumb]
  @extension_whitelist ~w(.jpg .jpeg .png, .JPG, .JPEG, .PNG)

  def validate({ file, _ }), do: @extension_whitelist |> Enum.member?(Path.extname(file.file_name))

  def transform(:thumb,  _), do: {:convert, "-thumbnail 100x100^ -gravity center -extent 100x100", :png}
  def transform(:medium, _), do: {:convert, "-background none -strip -thumbnail 100x100",          :png}

  def default_url(:thumb),   do: "https://placehold.it/100x100"
  def default_url(:medium),  do: "https://placehold.it/300x300"
  def default_url(:original),do: "https://placehold.it/1000x1000"

  def __storage do
    case Application.get_env(:awesome_api_v2, :environment) do
      :dev  -> Arc.Storage.Local
      :prod -> Arc.Storage.Local
      :test -> Arc.Storage.Local
    end
  end

  # must match ‘/:class/:attachment/:id_partition/:style/:filename’ from paperclip config
  # https://d1zr4x9rt15c9g.cloudfront.net/users/avatars/000/000/031/original/1498294039.jpeg?1498294039
  #
  def storage_dir(style, { file, legacy }), do: "system/users/avatars/#{ id_partition_part(legacy) }/#{ style }" |> String.downcase

  def id_partition_part(legacy) do
   String.pad_leading("#{ legacy.id }", 9, "0")
    |> String.split(~r/\d{3}/, include_captures: true, trim: true)
    |> Enum.join("/")
 end
end

# import Ecto.Query
# current_user = AwesomeApiV2.Web.User |> limit(1) |> AwesomeApiV2.Repo.one
# AwesomeApiV2.Web.User.Avatar.url({ "avatar.png", current_user}, :medium)
