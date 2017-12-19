defmodule AwesomeApiV2.Web.BaseController do
  # use AwesomeApiV2.Web, :controller

  defmacro __using__(opts) do
    quote bind_quoted: [opts: opts] do
      defp resource_name do
        opts || (__MODULE__ |> Module.split |> Enum.at(-1) |> String.replace("Controller", "") |> String.downcase)
      end

      defp resource_view do
        AwesomeApiV2.Web |> Module.concat("#{ resource_name() |> String.capitalize }View")
      end

      def show(conn, _opt) do
        render(conn, resource_view(), 'show.json', resource: resource(conn))
      end

      defoverridable [show: 2, resource_view: 0]
    end
  end
end
