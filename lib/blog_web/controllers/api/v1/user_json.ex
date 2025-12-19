defmodule BlogWeb.Api.V1.UserJSON do
  def token(%{id: id, token: token}) do
    %{id: id, token: token}
  end
end
