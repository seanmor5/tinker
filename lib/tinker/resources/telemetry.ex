defmodule Tinker.Resources.Telemetry do
  @moduledoc """
  Resource for interacting with Tinker telemetry.
  """

  alias Tinker.HTTP
  alias Tinker.Types.TelemetrySendRequest

  @doc """
  Accepts batches of SDK telemetry events for analytics and diagnostics.
  """
  @spec send(Client.t(), TelemetrySendRequest.t()) :: {:ok, map()} | {:error, any()}
  def send(client, %TelemetrySendRequest{} = request) do
    HTTP.post(client, "/api/v1/telemetry", request)
  end
end
