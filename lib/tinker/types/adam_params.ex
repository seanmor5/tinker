defmodule Tinker.Types.AdamParams do
  @moduledoc """
  Parameters for the Adam optimizer.
  """
  @derive Jason.Encoder
  defstruct learning_rate: 0.0001,
            beta1: 0.9,
            beta2: 0.95,
            eps: 1.0e-12,
            weight_decay: 0.0,
            grad_clip_norm: 0.0

  @type t :: %__MODULE__{
          learning_rate: float(),
          beta1: float(),
          beta2: float(),
          eps: float(),
          weight_decay: float(),
          grad_clip_norm: float()
        }
end
