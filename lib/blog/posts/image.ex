defmodule Blog.Posts.Image do
  use Ecto.Schema
  import Ecto.Changeset

  @primary_key {:id, Ecto.ULID, autogenerate: true}
  @foreign_key_type Ecto.ULID

  schema "images" do
    field :content_type, :string
    field :filename, :string
    field :object_path, :string
    belongs_to :post, Blog.Posts.Post
    belongs_to :user, Blog.Accounts.User

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(image, attrs, user_scope) do
    image
    |> cast(attrs, [:content_type, :filename, :object_path, :post_id])
    |> validate_required([:content_type, :filename, :object_path, :post_id])
    |> put_change(:user_id, user_scope.user.id)
  end
end
