defmodule Tinker.Resources.Futures do
  @moduledoc """
  Resource for interacting with Tinker futures.
  """

  alias Tinker.HTTP
  alias Tinker.Types.FutureRetrieveRequest

  @doc """
  Retrieves the result of a future by its ID.
  """
  @spec retrieve(Client.t(), FutureRetrieveRequest.t()) :: {:ok, map()} | {:error, any()}
  def retrieve(client, %FutureRetrieveRequest{} = request) do
    HTTP.post(client, "/api/v1/retrieve_future", request)
  end
end
