defmodule App.Repo.Migrations.DeletePlanets do
  use Ecto.Migration

  def change do
    drop table(:planets)

  end
end
