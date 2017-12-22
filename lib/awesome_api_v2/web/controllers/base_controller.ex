defmodule AwesomeApiV2.Web.BaseController do
  defmacro __using__(opts) do
    quote bind_quoted: [opts: opts] do
      use AwesomeApiV2.Web, :controller
      import Plug.Conn

      @resource_name Atom.to_string(opts)

      @use_authenticate false

      # @authenticate [:show, :index, :create, :update, :destroy]

      plug AwesomeApiV2.Web.AuthenticateUser when @use_authenticate
      plug :assign_resource

      action_fallback AwesomeApiV2.Web.FallbackController

      defp resource_name do
        @resource_name || (__MODULE__ |> Module.split |> List.last |> String.replace("Controller", "") |> String.downcase)
      end

      defp resource_view, do: AwesomeApiV2.Web |> Module.concat("#{ resource_name() |> String.capitalize }View")

      def show(conn, _opt), do: Phoenix.Controller.render(conn, resource_view(), "show.json", resource: conn.assigns.resource)

      def assign_resource(conn, _opt) do
        if conn.private.phoenix_action == :show do
          conn |> set_resource
        end
      end

      def set_resource(conn) do
        # implement me
      end

      defp authenticate(condition = true), do: @use_authenticate = condition

      defoverridable [show: 2, resource_view: 0, assign_resource: 2, set_resource: 1]
    end
  end
end
