defmodule FriendsTest do
  use ExUnit.Case
  doctest Friends

  test "insert" do
    person =
      %Friends.Person{}
      |> Friends.Person.changeset(%{
        first_name: "Michael",
        last_name: "Smith",
        pets: []
      })
      |> Friends.Repo.insert!()

    assert {:error,
            %Ecto.Changeset{
              changes: %{
                pets: [
                  %Ecto.Changeset{valid?: true},
                  %Ecto.Changeset{
                    errors: [
                      name:
                        {"has already been taken",
                         [constraint: :unique, constraint_name: "pets_owner_id_name_index"]}
                    ]
                  }
                ]
              }
            }} =
             person
             |> Friends.Person.changeset(%{
               pets: [%{name: "Buddy"}, %{name: "Buddy"}]
             })
             |> Friends.Repo.update()
  end
end
