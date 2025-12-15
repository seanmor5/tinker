defmodule Tinker.Types.OptimStepRequest do
  @moduledoc """
  Request to perform an optimization step.
  """
  alias Tinker.Types.AdamParams

  @derive Jason.Encoder
  defstruct [
    :adam_params,
    :model_id,
    :seq_id,
    type: "optim_step"
  ]

  @type t :: %__MODULE__{
          adam_params: AdamParams.t(),
          model_id: String.t(),
          seq_id: integer() | nil,
          type: String.t()
        }
end
