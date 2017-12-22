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

      def show(conn, _opt), do: Phoenix.Controller.render(conn, resource_view(), "show.json", resource: conn.assigns.resource)

      def create(conn, params) do
        case creator(conn, params) do
          { :ok, %{ resource: resource } } ->
            conn
            |> put_status(:created)
            |> render(resource_view(), "create.json", resource: resource)
          { :error, :resource, changeset, %{} } ->
            conn
            |> put_status(:unprocessable_entity)
            |> render(resource_view(), "error.json", changeset: changeset)
          { :error, other_action, changeset, %{} } ->
            conn
            |> put_status(:unprocessable_entity)
            |> json(%{ errors: %{ base: [ Atom.to_string(other_action) ] } })
          { :error, changeset } ->
            conn
            |> put_status(:unprocessable_entity)
            |> render(AwesomeApiV2.Web.ChangesetView, "error.json", changeset: changeset)
        end
      end

      defp creator do
        # implement me if u need
      end

      defoverridable [show: 2, create: 2, resource_view: 0, creator: 0]
    end
  end
end
