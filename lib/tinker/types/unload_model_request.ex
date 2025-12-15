defmodule Tinker.Types.UnloadModelRequest do
  @moduledoc """
  Request to unload a model.
  """
  @derive Jason.Encoder
  defstruct [
    :model_id,
    type: "unload_model"
  ]

  @type t :: %__MODULE__{
          model_id: String.t(),
          type: String.t()
        }
end
