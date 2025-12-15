defmodule Mix.Tasks.Tinker.Version do
  @moduledoc """
  Prints the Tinker library version.

      $ mix tinker.version
  """
  use Mix.Task

  def run(_args) do
    {:ok, vsn} = :application.get_key(:tinker, :vsn)
    IO.puts("tinker #{vsn}")
  end
end
