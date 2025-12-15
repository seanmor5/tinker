defmodule Tinker.Types.ForwardBackwardInput do
  @moduledoc """
  Input data for the forward/backward pass.
  """
  alias Tinker.Types.Datum

  @derive Jason.Encoder
  defstruct [
    :data,
    :loss_fn,
    :loss_fn_config
  ]

  @type t :: %__MODULE__{
          data: list(Datum.t()),
          loss_fn: String.t(),
          loss_fn_config: map() | nil
        }
end
