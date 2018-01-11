defmodule AwesomeApiV2.Web.SessionView do
  use AwesomeApiV2.Web, :view

  def render("show.json", %{session: session}) do
    %{
      session: %{
        token: session.token,
      },
      user:  render_one(session.user, AwesomeApiV2.Web.UserView, "show.json")
    }
  end

  def render("session.json", %{session: session}) do
    %{
      session: %{
        token: session.token,
      },
      user:  render_one(session.user, AwesomeApiV2.Web.UserView, "show.json")
    }
  end

  def render("error.json", _assigns) do
    %{
      errors: "Invalid credentials"
    }
  end
end


# my_token = %{ user_id: 1 } |> token |> with_signer(hs256(Application.get_env(:awesome_api_v2, :jwt_secret))) |> sign | get_compact

# ( my_token |> token |> verify(hs256(Application.get_env(:awesome_api_v2, :jwt_secret))) |> get_claims ).claims.user_id
