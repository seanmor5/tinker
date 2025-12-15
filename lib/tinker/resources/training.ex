defmodule Tinker.Resources.Training do
  @moduledoc """
  Resource for interacting with Tinker training.
  """

  alias Tinker.HTTP
  alias Tinker.Types.{ForwardRequest, ForwardBackwardRequest, OptimStepRequest}

  @doc """
  Performs a forward pass through the model.
  """
  @spec forward(Client.t(), ForwardRequest.t()) :: {:ok, map()} | {:error, any()}
  def forward(client, %ForwardRequest{} = request) do
    HTTP.post(client, "/api/v1/forward", request)
  end

  @doc """
  Performs a forward and backward pass through the model.
  """
  @spec forward_backward(Client.t(), ForwardBackwardRequest.t()) :: {:ok, map()} | {:error, any()}
  def forward_backward(client, %ForwardBackwardRequest{} = request) do
    HTTP.post(client, "/api/v1/forward_backward", request)
  end

  @doc """
  Performs an optimization step to update model parameters.
  """
  def optim_step(client, %OptimStepRequest{} = request) do
    HTTP.post(client, "/api/v1/optim_step", request)
  end

  @doc """
  Lists all training runs.
  """
  @spec list_runs(Client.t(), keyword()) :: {:ok, map()} | {:error, any()}
  def list_runs(client, opts \\ []) do
    params = Keyword.take(opts, [:limit, :offset])
    HTTP.get(client, "/api/v1/training_runs", params: params)
  end

  @doc """
  Gets details of a specific training run.
  """
  @spec get_run(Client.t(), String.t()) :: {:ok, map()} | {:error, any()}
  def get_run(client, run_id) do
    HTTP.get(client, "/api/v1/training_runs/#{run_id}")
  end
end
