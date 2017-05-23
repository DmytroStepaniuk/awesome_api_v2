defmodule AwesomeApiV2.Web.Avatar do
  use Arc.Definition
  use Arc.Ecto.Definition # Include ecto support (requires package arc_ecto installed):

  import Inflex

  def acl(:original, _), do: :public_read
  def acl(:thumb, _), do: :public_read

  # To add a thumbnail version:
  @versions [:original, :thumb]

  # Whitelist file extensions:
  def validate({file, _}) do
    ~w(.jpg .jpeg .png) |> Enum.member?(Path.extname(file.file_name))
  end

  # Define a thumbnail transformation:
  # def transform(:thumb, _) do
  #   {:convert, "-strip -thumbnail 250x250^ -gravity center -extent 250x250 -format png", :png}
  # end

  # Define a thumbnail transformation:
  def transform(:thumb, _) do
    {:convert, "-background none -strip -thumbnail 50x50", :png}
  end

  # must match ‘/:class/:attachment/:id_partition/:style/:filename’ from paperclip config
  def storage_dir(version, {_file, scope}) do
    "#{ class_part(scope) }/assets/#{ id_partition_part(scope) }/#{version}"
  end

  def class_part(_scope) do
    # scope.type |> Inflex.pluralize |> Macro.underscore
    "users"
  end

  def id_partition_part(scope) do
    String.pad_leading("#{ scope.id }", 9, "0")
      |> String.split(~r/\d{3}/, include_captures: true, trim: true)
      |> Enum.join("/")
  end

  # Override the persisted filenames:
  # def filename(version, _) do
  #   version
  # end

  # Override the storage directory:
  # def storage_dir(version, {file, scope}) do
  #   "uploads/user/avatars/#{scope.id}"
  # end

  # Provide a default URL if there hasn't been a file uploaded
  # def default_url(version, scope) do
  #   "/images/avatars/default_#{version}.png"
  # end

  # Specify custom headers for s3 objects
  # Available options are [:cache_control, :content_disposition,
  #    :content_encoding, :content_length, :content_type,
  #    :expect, :expires, :storage_class, :website_redirect_location]
  #
  # def s3_object_headers(version, {file, scope}) do
  #   [content_type: Plug.MIME.path(file.file_name)]
  # end
end
