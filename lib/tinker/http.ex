defmodule Tinker.HTTP do
  @moduledoc """
  HTTP client wrapper for Tinker API.
  """

  alias Tinker.Client

  @doc """
  Performs a POST request to the Tinker API.
  """
  @spec post(Client.t(), String.t(), map(), keyword()) :: {:ok, map()} | {:error, any()}
  def post(client, path, body, opts \\ []) do
    req_opts =
      [
        base_url: client.base_url,
        url: path,
        json: body,
        headers: [
          {"X-API-Key", client.api_key},
          {"Content-Type", "application/json"}
        ]
      ] ++ opts

    case Req.post(req_opts) do
      {:ok, %Req.Response{status: status, body: body}} when status in 200..299 ->
        {:ok, body}

      {:ok, %Req.Response{status: status, body: body}} ->
        {:error, %{status: status, body: body}}

      {:error, reason} ->
        {:error, reason}
    end
  end

  @doc """
  Performs a GET request to the Tinker API.
  """
  @spec get(Client.t(), String.t(), keyword()) :: {:ok, map()} | {:error, any()}
  def get(client, path, opts \\ []) do
    req_opts =
      [
        base_url: client.base_url,
        url: path,
        headers: [
          {"X-API-Key", client.api_key},
          {"Content-Type", "application/json"}
        ]
      ] ++ opts

    case Req.get(req_opts) do
      {:ok, %Req.Response{status: status, body: body}} when status in 200..299 ->
        {:ok, body}

      {:ok, %Req.Response{status: status, body: body}} ->
        {:error, %{status: status, body: body}}

      {:error, reason} ->
        {:error, reason}
    end
  end
end
