defmodule Blog.Repo.Migrations.CreateImages do
  use Ecto.Migration

  def change do
    create table(:images) do
      add :content_type, :string
      add :filename, :string
      add :object_path, :string
      add :post_id, references(:posts, on_delete: :delete_all)
      add :user_id, references(:users, on_delete: :delete_all)

      timestamps(type: :utc_datetime)
    end

    create index(:images, [:user_id])

    create index(:images, [:post_id])
  end
end
