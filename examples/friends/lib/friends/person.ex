defmodule Friends.Person do
  use Ecto.Schema

  import Ecto.Changeset

  schema "people" do
    field :first_name, :string
    field :last_name, :string
    field :age, :integer

    has_many :pets, Friends.Pet, foreign_key: :owner_id
  end

  def changeset(person, params \\ %{}) do
    person
    |> cast(params, [:first_name, :last_name, :age])
    |> validate_required([:first_name, :last_name])
    |> cast_assoc(:pets,
      with: &Friends.Pet.changeset/3,
      sort_param: :pet_sort,
      drop_param: :pet_drop
    )
  end
end
