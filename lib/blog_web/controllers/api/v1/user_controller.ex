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

  def refresh_token(conn, _) do
    user = conn.assigns.current_scope.user
    render(conn, :token, %{id: user.id, token: gen_token(user)})
  end

  def logout(conn, %{"token" => token}) do
    token = Base.url_decode64!(token)

    case Accounts.delete_user_session_token(token) do
      :ok -> send_resp(conn, 200, "OK")
      _ -> send_resp(conn, 400, "Bad Request")
    end
  end

  def terminate(conn, _) do
    user = conn.assigns.current_scope.user

    case Accounts.terminate_user(user) do
      {:ok, _user} ->
        send_resp(conn, 200, "OK")

      _ ->
        send_resp(conn, 400, "Bad Request")
    end
  end

  defp gen_token(user) do
    user
    |> Accounts.generate_user_session_token()
    |> Base.url_encode64()
  end
end
