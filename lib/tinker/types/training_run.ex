defmodule Tinker.Types.TrainingRun do
  @moduledoc """
  Training run information.
  """
  alias Tinker.Types.Checkpoint

  @derive Jason.Encoder
  defstruct [
    :training_run_id,
    :base_model,
    :model_owner,
    :is_lora,
    :corrupted,
    :lora_rank,
    :last_request_time,
    :last_checkpoint,
    :last_sampler_checkpoint,
    :user_metadata
  ]

  @type t :: %__MODULE__{
          training_run_id: String.t(),
          base_model: String.t(),
          model_owner: String.t(),
          is_lora: boolean(),
          corrupted: boolean(),
          lora_rank: integer() | nil,
          last_request_time: String.t(),
          last_checkpoint: Checkpoint.t() | nil,
          last_sampler_checkpoint: Checkpoint.t() | nil,
          user_metadata: map() | nil
        }
end
