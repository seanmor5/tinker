defmodule Tinker.Types.Datum do
  @moduledoc """
  Data item for forward/backward pass.
  """
  alias Tinker.Types.{ModelInput, TensorData}

  @derive Jason.Encoder
  defstruct [
    :loss_fn_inputs,
    :model_input
  ]

  @type t :: %__MODULE__{
          loss_fn_inputs: %{optional(String.t()) => TensorData.t()},
          model_input: ModelInput.t()
        }
end
