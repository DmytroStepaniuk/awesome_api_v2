defmodule AwesomeApiV2.Web.BaseController do
  # use AwesomeApiV2.Web, :controller

  defmacro __using__(_) do
    quote do
      defp view do
        AwesomeApiV2.Web |> Module.concat("#{ @resource_name |> Atom.to_string |> String.capitalize }View")
      end

      defp template_name_for_show do
        #{ @resource_name |> Atom.to_string }.json"
      end

      def show(conn, _opt) do
        render(conn, view(), template_name_for_show(), resource: resource(conn))
      end

      defoverridable [show: 2, view: 0, template_name_for_show: 0]
    end
  end
end
