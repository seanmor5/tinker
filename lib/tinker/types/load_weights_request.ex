defmodule Tinker.Types.LoadWeightsRequest do
  @moduledoc """
  Request to load weights.
  """
  @derive Jason.Encoder
  defstruct [
    :model_id,
    :path,
    :seq_id,
    type: "load_weights"
  ]

  @type t :: %__MODULE__{
          model_id: String.t(),
          path: String.t(),
          seq_id: integer() | nil,
          type: String.t()
        }
end
