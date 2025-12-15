defmodule Tinker.Types.TensorData do
  @moduledoc """
  Flattened tensor data as array of numbers.
  """
  @derive Jason.Encoder
  defstruct [
    :data,
    :dtype,
    :shape
  ]

  @type t :: %__MODULE__{
          data: list(number()),
          dtype: String.t(),
          shape: list(integer()) | nil
        }
end
