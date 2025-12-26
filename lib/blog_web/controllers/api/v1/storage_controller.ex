defmodule BlogWeb.Api.V1.StorageController do
  use BlogWeb, :controller

  alias Blog.Posts

  def upload(conn, %{"file" => file, "id" => post_id}) do
    scope = conn.assigns.current_scope

    file
    |> Buckets.Object.from_upload()
    |> Blog.Cloud.insert()
    |> case do
      {:ok, stored} ->
        case Posts.create_image(scope, %{
               post_id: post_id,
               filename: stored.filename,
               object_path: stored.location.path,
               content_type: stored.metadata.content_type
             }) do
          {:ok, _image} -> send_resp(conn, 200, "OK")
          {:error, reason} -> {:error, reason}
        end

      {:error, reason} ->
        {:error, reason}
    end
  end
end
