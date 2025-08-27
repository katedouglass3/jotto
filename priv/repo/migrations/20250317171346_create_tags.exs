defmodule App.Repo.Migrations.CreateTags do
  use Ecto.Migration

  def up do
    create table(:tags) do
      add :name, :string
    end

    create unique_index(:tags, :name)

    flush()

    ~w(Bucknell Sports Photograpy Nature)
    |> Enum.each(&App.Content.create_tag(%{name: &1}))

    create table(:pages_tags) do
      add :page_id, references(:pages, on_delete: :delete_all), null: false
      add :tag_id, references(:tags, on_delete: :delete_all), null: false
    end

    create unique_index(:pages_tags, [:page_id, :tag_id])
    create index(:pages_tags, :tag_id)
    create index(:pages_tags, :page_id)

  end

  def down do
    drop table(:pages_tags)
    drop unique_index(:tags, :name)
    drop table(:tags)
  end
end
