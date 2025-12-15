defmodule Tinker.Types.GetInfoRequest do
  @moduledoc """
  Request to get model info.
  """
  @derive Jason.Encoder
  defstruct [
    :model_id,
    type: "get_info"
  ]

  @type t :: %__MODULE__{
          model_id: String.t(),
          type: String.t()
        }
end
