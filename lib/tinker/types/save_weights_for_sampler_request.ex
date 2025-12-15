defmodule Tinker.Types.SaveWeightsForSamplerRequest do
  @moduledoc """
  Request to save weights for sampler.
  """
  @derive Jason.Encoder
  defstruct [
    :model_id,
    :path,
    :seq_id,
    type: "save_weights_for_sampler"
  ]

  @type t :: %__MODULE__{
          model_id: String.t(),
          path: String.t(),
          seq_id: integer() | nil,
          type: String.t()
        }
end
