defmodule AwesomeApiV2.Web.LobbyChannel do
  use Phoenix.Channel

  require Logger

  # def join("lobby", _payload, socket) do
  #   {:ok, socket}
  # end

  # def join("*", _payload, socket) do
  #   Logger.info "join * --> #{ inspect socket }"

  #   {:ok, socket}
  # end

  # def join(_, message, socket) do
  #   Logger.info "join * --> #{ inspect socket }"
  # end

  # def join(_, _, socket) do
  #   Logger.info "join * --> #{  }"

  #   {:ok, socket}
  # end

  # def join("room:" <> _id, _params, socket) do
  #   {:ok, socket}
  # end

  # def join("rooms:lobby", message, socket) do
  #   Process.flag(:trap_exit, true)
  #   :timer.send_interval(5000, :ping)
  #   send(self, {:after_join, message})

  #   {:ok, socket}
  # end

  # def join("*", _payload, socket) do
  #   Logger.info "join * --> #{ inspect socket }"

  #   broadcast socket, "user:entered", username: "anonymous"

  #   {:ok, socket}
  # end

  # def join("rooms:lobby", message, socket) do
  #   Process.flag(:trap_exit, true)
  #   send(self(), {:after_join, message})
  #   {:ok, socket}
  # end

  # def join("rooms:" <> _something_else, _msg, _socket) do
  #   {:error, %{reason: "can't do this"}}
  # end

  # def event("new:message", socket, message) do
  #   broadcast socket, "new:message", message
  #   {:ok, socket}
  # end

  # def join(nil, _payload, socket) do
  #   Logger.info "1"

  #   {:ok, socket}
  # end

  # def join(topic, %{ claims: claims, resource: _resource }, socket) do
  #   if true do
  #     { :ok, %{ message: "Joined" }, socket }
  #   else
  #     { :error, :authentication_required }
  #   end
  # end

  # def join(_room, _payload, _socket) do
  #   { :error, :authentication_required }
  # end

  # Channels can be used in a request/response fashion
  # by sending replies to requests from the client
  # def handle_in("ping", payload, socket) do
  #   Logger.info("ping")

  #   {:reply, {:ok, payload}, socket}
  # end

  # def handle_in(_, payload, socket) do
  #   # broadcast! socket, "new_message", payload

  #   Logger.info("message: #{ payload["message"] }")

  #   Logger.info("name: #{ payload["name"] }")

  #   {:ok, socket}
  # end

  # def handle_in("new_message", payload, socket) do
  #   broadcast! socket, "new_message", payload

  #   Logger.info("message: #{ payload["message"] }")

  #   Logger.info("name: #{ payload["name"] }")

  #   {:noreply, socket}
  # end

  # def handle_info(_, socket) do
  #   Logger.info("joined!")

  #   broadcast! socket, "user:entered", %{}

  #   push socket, "joined", %{status: "connected"}

  #   {:noreply, socket}
  # end

  # def handle_info({:after_join, msg}, socket) do
  #   broadcast! socket, "user:entered", %{user: msg["user"]}

  #   push socket, "join", %{status: "connected"}

  #   {:noreply, socket}
  # end

  # #
  # # added
  # #
  # def handle_info(:ping, socket) do
  #   push socket, "new:msg", %{user: "SYSTEM", body: "ping"}

  #   {:noreply, socket}
  # end

  # def terminate(reason, _socket) do
  #   Logger.debug "> leave #{inspect reason}"
  #   :ok
  # end
end
