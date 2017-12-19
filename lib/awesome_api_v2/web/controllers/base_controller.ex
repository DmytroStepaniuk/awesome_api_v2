defmodule AwesomeApiV2.Web.BaseController do
  import Plug.Conn

  defmacro __using__(opts) do
    quote bind_quoted: [opts: opts] do
      # use Phoenix.Controller, namespace: AwesomeApiV2.Web
      import Plug.Conn

      @resource_name opts

      defp resource_name do
        @resource_name || (__MODULE__ |> Module.split |> Enum.at(-1) |> String.replace("Controller", "") |> String.downcase)
      end

      defp resource_view do
        AwesomeApiV2.Web |> Module.concat("#{ resource_name() |> String.capitalize }View")
      end

      def show(conn, _opt) do
        Phoenix.Controller.render(conn, "show.json", resource: resource(conn))
      end

      defoverridable [show: 2, resource_view: 0]
    end
  end
end
