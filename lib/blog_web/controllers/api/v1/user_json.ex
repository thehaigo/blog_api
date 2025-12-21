defmodule BlogWeb.Api.V1.UserJSON do
  def token(%{id: id, token: token}) do
    %{id: id, token: token}
  end

  def status(%{user: user, inserted_at: token_inserted_at}) do
    %{
      id: user.id,
      email: user.email,
      token_inserted_at: token_inserted_at
    }
  end
end
