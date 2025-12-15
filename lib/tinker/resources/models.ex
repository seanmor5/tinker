defmodule Tinker.Resources.Models do
  @moduledoc """
  Resource for interacting with Tinker models.
  """

  alias Tinker.HTTP
  alias Tinker.Types.{CreateModelRequest, GetInfoRequest, UnloadModelRequest}

  @doc """
  Creates a new model.
  """
  @spec create(Client.t(), CreateModelRequest.t()) :: {:ok, map()} | {:error, any()}
  def create(client, %CreateModelRequest{} = request) do
    HTTP.post(client, "/api/v1/create_model", request)
  end

  @doc """
  Retrieves information about the current model.
  """
  @spec get_info(Client.t(), GetInfoRequest.t()) :: {:ok, map()} | {:error, any()}
  def get_info(client, %GetInfoRequest{} = request) do
    HTTP.post(client, "/api/v1/get_info", request)
  end

  @doc """
  Unload the model weights and ends the user's session.
  """
  @spec unload(Client.t(), UnloadModelRequest.t()) :: {:ok, map()} | {:error, any()}
  def unload(client, %UnloadModelRequest{} = request) do
    HTTP.post(client, "/api/v1/unload_model", request)
  end
end
