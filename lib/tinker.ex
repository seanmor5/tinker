defmodule Tinker do
  @moduledoc """
  Main entry point for the Tinker API client.
  """

  alias Tinker.Client

  alias Tinker.Resources.{
    Models,
    Service,
    Training,
    Weights,
    Sampling,
    Futures,
    Telemetry
  }

  @doc """
  Creates a new Tinker client.
  """
  defdelegate new(opts \\ []), to: Client

  # Models
  defdelegate create_model(client, request), to: Models, as: :create
  defdelegate get_model_info(client, request), to: Models, as: :get_info
  defdelegate unload_model(client, request), to: Models, as: :unload

  # Service
  defdelegate get_server_capabilities(client), to: Service
  defdelegate health_check(client), to: Service
  defdelegate create_session(client, request), to: Service
  defdelegate session_heartbeat(client, session_id), to: Service
  defdelegate create_sampling_session(client, request), to: Service

  # Training
  defdelegate forward(client, request), to: Training
  defdelegate forward_backward(client, request), to: Training
  defdelegate optim_step(client, request), to: Training

  @spec list_training_runs(Client.t(), keyword()) :: {:ok, map()} | {:error, any()}
  defdelegate list_training_runs(client, opts \\ []), to: Training, as: :list_runs

  @spec get_training_run(Client.t(), String.t()) :: {:ok, map()} | {:error, any()}
  defdelegate get_training_run(client, run_id), to: Training, as: :get_run

  # Weights
  defdelegate load_weights(client, request), to: Weights, as: :load
  defdelegate save_weights(client, request), to: Weights, as: :save
  defdelegate save_weights_for_sampler(client, request), to: Weights, as: :save_for_sampler
  defdelegate list_checkpoints(client, model_id), to: Weights, as: :list
  defdelegate delete_checkpoint(client, model_id, checkpoint_id), to: Weights
  defdelegate get_checkpoint_archive_url(client, model_id, checkpoint_id), to: Weights

  # Sampling
  defdelegate asample(client, request), to: Sampling

  # Futures
  defdelegate retrieve_future(client, request), to: Futures, as: :retrieve

  # Telemetry
  defdelegate send_telemetry(client, request), to: Telemetry, as: :send
end
