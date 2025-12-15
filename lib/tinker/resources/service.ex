defmodule Tinker.Resources.Service do
  @moduledoc """
  Resource for interacting with Tinker service.
  """

  alias Tinker.HTTP
  alias Tinker.Types.{CreateSessionRequest, CreateSamplingSessionRequest, SessionHeartbeatRequest}

  @doc """
  Retrieves information about supported models and server capabilities.
  """
  def get_server_capabilities(client) do
    HTTP.post(client, "/api/v1/get_server_capabilities", %{})
  end

  @doc """
  Checks if the API server is ready.
  """
  def health_check(client) do
    HTTP.post(client, "/api/v1/healthz", %{})
  end

  @doc """
  Creates a new session.
  """
  @spec create_session(Client.t(), CreateSessionRequest.t()) :: {:ok, map()} | {:error, any()}
  def create_session(client, %CreateSessionRequest{} = request) do
    HTTP.post(client, "/api/v1/create_session", request)
  end

  @doc """
  Send a heartbeat for an active session to keep it alive.
  """
  @spec session_heartbeat(Client.t(), String.t()) :: {:ok, map()} | {:error, any()}
  def session_heartbeat(client, session_id) do
    request = %SessionHeartbeatRequest{session_id: session_id}
    HTTP.post(client, "/api/v1/session_heartbeat", request)
  end

  @doc """
  Creates a new sampling session.
  """
  @spec create_sampling_session(Client.t(), CreateSamplingSessionRequest.t()) ::
          {:ok, map()} | {:error, any()}
  def create_sampling_session(client, %CreateSamplingSessionRequest{} = request) do
    HTTP.post(client, "/api/v1/create_sampling_session", request)
  end
end
