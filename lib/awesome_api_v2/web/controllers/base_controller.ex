defmodule AwesomeApiV2.Web.BaseController do
  # use AwesomeApiV2.Web, :controller

  defmacro __using__(_) do
    quote do
      defp resource_name,   do: __MODULE__ |> Module.split |> Enum.at(-1) |> String.replace("Controller", "") |> String.downcase

      defp resource_view,   do: AwesomeApiV2.Web |> Module.concat("#{ resource_name |> String.capitalize }View")

      def show(conn, _opt), do: render(conn, resource_view(), 'show.json', resource: resource(conn))

      defoverridable [show: 2, resource_view: 0, template_name_for_show: 0]
    end
  end
end
