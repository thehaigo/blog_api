defmodule BlogWeb.Api.V1.PostController do
  use BlogWeb, :controller

  alias Blog.Posts
  alias Blog.Posts.Post

  action_fallback BlogWeb.FallbackController

  def index(conn, _params) do
    posts = Posts.list_posts(conn.assigns.current_scope)
    render(conn, :index, posts: posts)
  end

  def create(conn, %{"post" => post_params}) do
    with {:ok, %Post{} = post} <- Posts.create_post(conn.assigns.current_scope, post_params) do
      conn
      |> put_status(:created)
      |> put_resp_header("location", ~p"/api/api/v1/posts/#{post}")
      |> render(:show, post: post)
    end
  end

  def show(conn, %{"id" => id}) do
    post = Posts.get_post!(conn.assigns.current_scope, id)
    render(conn, :show, post: post)
  end

  def update(conn, %{"id" => id, "post" => post_params}) do
    post = Posts.get_post!(conn.assigns.current_scope, id)

    with {:ok, %Post{} = post} <- Posts.update_post(conn.assigns.current_scope, post, post_params) do
      render(conn, :show, post: post)
    end
  end

  def delete(conn, %{"id" => id}) do
    post = Posts.get_post!(conn.assigns.current_scope, id)

    with {:ok, %Post{}} <- Posts.delete_post(conn.assigns.current_scope, post) do
      send_resp(conn, :no_content, "")
    end
  end
end
