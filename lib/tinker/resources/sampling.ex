defmodule Tinker.Resources.Sampling do
  @moduledoc """
  Resource for interacting with Tinker sampling.
  """

  alias Tinker.HTTP
  alias Tinker.Types.SampleRequest

  @doc """
  Generates samples from the model using the specified sampling parameters.
  """
  @spec asample(Client.t(), SampleRequest.t()) :: {:ok, map()} | {:error, any()}
  def asample(client, %SampleRequest{} = request) do
    HTTP.post(client, "/api/v1/asample", request)
  end
end
