defmodule AwesomeApiV2.Web.BaseController do
  defmacro __using__(opts) do
    quote bind_quoted: [opts: opts] do
      @resource_name opts

      defp resource_name do
        @resource_name || (__MODULE__ |> Module.split |> List.last |> String.replace("Controller", "") |> String.downcase)
      end

      defp resource_view, do: AwesomeApiV2.Web |> Module.concat("#{ resource_name() |> String.capitalize }View")

      def show(conn, _opt), do: Phoenix.Controller.render(conn, resource_view(), "show.json", resource: resource(conn))

      defoverridable [show: 2, resource_view: 0]
    end
  end
end
