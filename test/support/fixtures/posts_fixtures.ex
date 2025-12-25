defmodule Forum.PostsFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Forum.Posts` context.
  """

  @doc """
  Generate a post.
  """
  def post_fixture(attrs \\ %{}) do
    {:ok, post} =
      attrs
      |> Enum.into(%{
        email: "some email",
        name: "some name"
      })
      |> Forum.Posts.create_post()

    post
  end
end
