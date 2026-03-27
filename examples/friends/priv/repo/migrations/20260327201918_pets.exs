defmodule Friends.Repo.Migrations.Pets do
  use Ecto.Migration

  def change do
    create table(:pets) do
      add(:name, :string)
      add(:owner_id, references(:people), null: false)

      timestamps()
    end

    execute("""
      ALTER TABLE "pets"
      ADD CONSTRAINT "pets_owner_id_name_index" UNIQUE (owner_id, name) DEFERRABLE INITIALLY DEFERRED
    """)
  end
end
