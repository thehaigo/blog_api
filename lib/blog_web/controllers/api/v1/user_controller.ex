defmodule BlogWeb.Api.V1.UserController do
  use BlogWeb, :controller

  alias Blog.Accounts

  action_fallback BlogWeb.FallbackController

  def register(conn, %{"user" => user_params}) do
    case Accounts.register_guest_user(user_params) do
      {:ok, user} ->
        render(conn, :token, %{id: user.id, token: gen_token(user)})

      {:error, changeset} ->
        {:error, changeset}
    end
  end

  def status(conn, _params) do
    user = conn.assigns.current_scope.user
    inserted_at = conn.assigns.token_inserted_at
    render(conn, :status, %{user: user, inserted_at: inserted_at})
  end

  defp gen_token(user) do
    user
    |> Accounts.generate_user_session_token()
    |> Base.url_encode64()
  end
end
