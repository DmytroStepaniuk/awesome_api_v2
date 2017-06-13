defmodule AwesomeApiV2.Web.MessageController do
  use AwesomeApiV2.Web, :controller

  plug AwesomeApiV2.Web.AuthenticateUser

  action_fallback AwesomeApiV2.Web.FallbackController

  def index(conn, params) do
    current_user = current_user_of conn

    chat_user = AwesomeApiV2.Web.Finders.ChatUserFinder.find_user_chat_by params["chat_id"], current_user.id

    case chat_user do
      nil ->
        conn
        |> put_status(403)
        |> render(AwesomeApiV2.Web.ErrorView, "403.json", %{message: "You are not able to get messages from this chat."})

      %AwesomeApiV2.Web.ChatUser{} ->
        render(conn, "index.json", messages: collection(conn, params, current_user.id))
    end
  end

  def create(conn, params) do
    current_user = current_user_of conn

    chat_user = AwesomeApiV2.Web.Finders.ChatUserFinder.find_user_chat_by params["chat_id"], current_user.id

    case chat_user do
      nil ->
        conn
        |> put_status(403)
        |> render(AwesomeApiV2.Web.ErrorView, "403.json", %{message: "You are not able to create messages to this chat."})
    end

    case AwesomeApiV2.Web.MessageFactory.create(conn, current_user, chat_user.chat, params["message"]) do
      { :ok, %{message: message} } ->
        conn
        |> put_status(:created)
        # |> put_resp_header("location", message_path(conn, :show))
        |> render("show.json", message: message)
      {:error, :message, changeset, %{}} ->
        conn
        |> put_status(:unprocessable_entity)
        |> render(AwesomeApiV2.Web.ChangesetView, "error.json", changeset: changeset)
      {:error, :send_message_to_socket, changeset, %{}} ->
        conn
        |> put_status(:unprocessable_entity)
        |> json(%{errors: %{ send_message_to_socket: ["sending failed"] } })
      { :error, changeset } ->
        conn
        |> put_status(:unprocessable_entity)
        |> render(AwesomeApiV2.Web.ChangesetView, "error.json", changeset: changeset)
    end
  end

  # def show(conn, %{"id" => id}) do
  #   message = Messages.get_message!(id)

  #   render(conn, "show.json", message: message)
  # end

  # def update(conn, %{"id" => id, "message" => message_params}) do
  #   message = Messages.get_message!(id)

  #   with {:ok, %Message{} = message} <- Messages.update_message(message, message_params) do
  #     render(conn, "show.json", message: message)
  #   end
  # end

  # def delete(conn, %{"id" => id}) do
  #   message = Messages.get_message!(id)
  #   with {:ok, %Message{}} <- Messages.delete_message(message) do
  #     send_resp(conn, :no_content, "")
  #   end
  # end

  #
  # PRIVATE
  #
  defp current_user_of(conn) do
    conn.assigns.current_user
  end

  defp collection(conn, params, current_user_id) do
    AwesomeApiV2.Web.MessagesSearcher.search_by conn, params, current_user_id
  end
end
