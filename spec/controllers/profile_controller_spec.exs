# https://github.com/kerryb/todo-phoenix/blob/4c7deee06cac2fac44556a9952fe60cdf95b9f5e/spec/controllers/item_controller_spec.exs

# https://github.com/maorleger/tracker2x2/blob/2dcf4682692dacf203e5971c9ac453ca90845b46/spec/controllers/auth_controller_spec.exs

defmodule AwesomeApiV2.ProfileControllerSpec do
  use ESpec.Phoenix, async: true, controller: AwesomeApiV2.Web.ProfileController

  import Plug.Test

  let :conn, do: assign(build_conn, :current_user, :current_user)

  describe "with logged user" do
    let :response do
      conn
        |> get( profile_path build_conn, :show )
    end

    it "to not raise error", do: expect(response.status).to eq 401
  end
end
