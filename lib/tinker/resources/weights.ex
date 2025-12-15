defmodule Tinker.Resources.Weights do
  @moduledoc """
  Resource for interacting with Tinker weights.
  """

  alias Tinker.HTTP
  alias Tinker.Types.{LoadWeightsRequest, SaveWeightsRequest, SaveWeightsForSamplerRequest}

  @doc """
  Loads model weights from disk.
  """
  @spec load(Client.t(), LoadWeightsRequest.t()) :: {:ok, map()} | {:error, any()}
  def load(client, %LoadWeightsRequest{} = request) do
    HTTP.post(client, "/api/v1/load_weights", request)
  end

  @doc """
  Saves model weights to disk.
  """
  @spec save(Client.t(), SaveWeightsRequest.t()) :: {:ok, map()} | {:error, any()}
  def save(client, %SaveWeightsRequest{} = request) do
    HTTP.post(client, "/api/v1/save_weights", request)
  end

  @doc """
  Saves model weights for sampler.
  """
  @spec save_for_sampler(Client.t(), SaveWeightsForSamplerRequest.t()) ::
          {:ok, map()} | {:error, any()}
  def save_for_sampler(client, %SaveWeightsForSamplerRequest{} = request) do
    HTTP.post(client, "/api/v1/save_weights_for_sampler", request)
  end

  @doc """
  Lists available model checkpoints (both training and sampler).
  """
  def list(client, model_id) do
    # Note: This is a GET request in the Python client, but our HTTP helper currently only supports POST.
    # I will need to update HTTP helper or use Req directly here.
    # Updating HTTP helper is better for consistency.
    path = "/api/v1/training_runs/#{model_id}/checkpoints"

    req_opts = [
      base_url: client.base_url,
      url: path,
      headers: [
        {"X-API-Key", client.api_key},
        {"Content-Type", "application/json"}
      ]
    ]

    case Req.get(req_opts) do
      {:ok, %Req.Response{status: status, body: body}} when status in 200..299 ->
        {:ok, body}

      {:ok, %Req.Response{status: status, body: body}} ->
        {:error, %{status: status, body: body}}

      {:error, reason} ->
        {:error, reason}
    end
  end

  @doc """
  Delete a checkpoint for the given training run.
  """
  def delete_checkpoint(client, model_id, checkpoint_id) do
    path = "/api/v1/training_runs/#{model_id}/checkpoints/#{checkpoint_id}"

    req_opts = [
      base_url: client.base_url,
      url: path,
      headers: [
        {"X-API-Key", client.api_key},
        {"Content-Type", "application/json"}
      ]
    ]

    case Req.delete(req_opts) do
      {:ok, %Req.Response{status: status, body: body}} when status in 200..299 ->
        {:ok, body}

      {:ok, %Req.Response{status: status, body: body}} ->
        {:error, %{status: status, body: body}}

      {:error, reason} ->
        {:error, reason}
    end
  end

  @doc """
  Get signed URL to download checkpoint archive.
  """
  def get_checkpoint_archive_url(client, model_id, checkpoint_id) do
    path = "/api/v1/training_runs/#{model_id}/checkpoints/#{checkpoint_id}/archive"

    req_opts = [
      base_url: client.base_url,
      url: path,
      headers: [
        {"X-API-Key", client.api_key},
        {"Content-Type", "application/json"},
        {"Accept", "application/gzip"}
      ],
      redirect: false
    ]

    case Req.get(req_opts) do
      {:ok, %Req.Response{status: 302, headers: headers}} ->
        location = List.keyfind(headers, "location", 0)

        case location do
          {"location", url} -> {:ok, %{url: url}}
          _ -> {:error, "No location header found"}
        end

      {:ok, %Req.Response{status: status, body: body}} ->
        {:error, %{status: status, body: body}}

      {:error, reason} ->
        {:error, reason}
    end
  end
end
