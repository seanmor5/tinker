defmodule Tinker.Types.SaveWeightsRequest do
  @moduledoc """
  Request to save weights.
  """
  @derive Jason.Encoder
  defstruct [
    :model_id,
    :path,
    :seq_id,
    type: "save_weights"
  ]

  @type t :: %__MODULE__{
          model_id: String.t(),
          path: String.t(),
          seq_id: integer() | nil,
          type: String.t()
        }
end
