defmodule Friends.Pet do
  use Ecto.Schema

  import Ecto.Changeset

  schema "pets" do
    field :name, :string

    belongs_to :owner, Friends.Person

    timestamps()
  end

  def changeset(pet, params, order) do
    pet
    |> cast(params, [:name])
    |> validate_required([:name])
    |> unique_constraint([:owner_id, :name], error_key: :name)
  end
end
