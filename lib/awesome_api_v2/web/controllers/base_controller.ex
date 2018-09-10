defmodule AwesomeApiV2.Web.BaseController do
  defmacro __using__(opts) do
    quote bind_quoted: [opts: opts] do
      use AwesomeApiV2.Web, :controller
      import Plug.Conn

      @resource_name Atom.to_string(opts)

      action_fallback AwesomeApiV2.Web.FallbackController

      defp resource_name do
        @resource_name || (__MODULE__ |> Module.split |> List.last |> String.replace("Controller", "") |> String.downcase)
      end

      defp resource_view, do: AwesomeApiV2.Web |> Module.concat("#{ resource_name() |> String.capitalize }View")

      defp resource_view_create, do: "create.json"

      def show(conn, _opt), do: Phoenix.Controller.render(conn, resource_view(), "show.json", resource: conn.assigns.resource)

      def index(conn, _opts) do
        Phoenix.Controller.render(
          conn,
          "index.json",
          collection:    conn.assigns.collection.entries,
          page_number:   conn.assigns.collection.page_number,
          page_size:     conn.assigns.collection.page_size,
          total_pages:   conn.assigns.collection.total_pages,
          total_entries: conn.assigns.collection.total_entries
        )
      end

      def create(conn, params) do
        case creator(conn, params) do
          { :ok, %{ resource: resource } } ->
            conn
            |> put_status(:created)
            |> render(resource_view(), resource_view_create(), resource: resource)
          { :error, :resource, changeset, %{} } ->
            conn
            |> put_status(:unprocessable_entity)
            |> render(resource_view(), "error.json", changeset: changeset)
          { :error, other_action, changeset, %{} } ->
            conn
            |> put_status(:unprocessable_entity)
            # |> json(%{ errors: %{ base: [ Atom.to_string(other_action) ] } })
            |> render(AwesomeApiV2.Web.ErrorView, "422.json", errors: [ Atom.to_string(other_action) ])
          { :error, changeset } ->
            conn
            |> put_status(:unprocessable_entity)
            |> render(AwesomeApiV2.Web.ChangesetView, "error.json", changeset: changeset)
        end
      end

      def update(conn, params) do
        case updater(conn, params) do
          { :ok, resource } ->
            render(conn, "show.json", resource: resource)
          { :error, changeset } ->
            conn
            |> put_status(:unprocessable_entity)
            |> render(AwesomeApiV2.Web.ChangesetView, "error.json", changeset: changeset)
        end
      end

      def delete(conn, params) do
        destroyer(conn, params)

        Phoenix.Controller.send_resp conn, :no_content, ""
      end

      defp creator(conn, params) do
        # implement me if u need
      end

      defp updater(conn, params) do
        #
      end

      defp destroyer(conn, params) do
        AwesomeApiV2.Repo.delete! conn.assigns.resource
      end

      defoverridable [
        show:                 2,
        index:                2,
        create:               2,
        update:               2,
        delete:               2,
        creator:              2,
        updater:              2,
        destroyer:            2,
        resource_view:        0,
        resource_view_create: 0
      ]
    end
  end
end
