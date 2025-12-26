defmodule BlogWeb.Api.V1.PostJSON do
  alias Blog.Posts.Post

  @doc """
  Renders a list of posts.
  """
  def index(%{posts: posts}) do
    %{data: for(post <- posts, do: data(post))}
  end

  @doc """
  Renders a single post.
  """
  def show(%{post: post}) do
    %{data: data(post)}
  end

  defp data(%Post{} = post) do
    %{
      id: post.id,
      text: post.text,
      images: Enum.map(post.images, & &1.object_path)
    }
  end
end
