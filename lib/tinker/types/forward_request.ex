defmodule Tinker.Types.ForwardRequest do
  @moduledoc """
  Request to perform a forward pass.
  """
  alias Tinker.Types.ForwardBackwardInput

  @derive Jason.Encoder
  defstruct [
    :forward_input,
    :model_id,
    :seq_id
  ]

  @type t :: %__MODULE__{
          forward_input: ForwardBackwardInput.t(),
          model_id: String.t(),
          seq_id: integer() | nil
        }
end
