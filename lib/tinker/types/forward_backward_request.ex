defmodule Tinker.Types.ForwardBackwardRequest do
  @moduledoc """
  Request to perform a forward and backward pass.
  """
  alias Tinker.Types.ForwardBackwardInput

  @derive Jason.Encoder
  defstruct [
    :forward_backward_input,
    :model_id,
    :seq_id
  ]

  @type t :: %__MODULE__{
          forward_backward_input: ForwardBackwardInput.t(),
          model_id: String.t(),
          seq_id: integer() | nil
        }
end
