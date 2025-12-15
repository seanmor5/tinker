defmodule Tinker.Types.Checkpoint do
  @moduledoc """
  Model checkpoint information.
  """
  @derive Jason.Encoder
  defstruct [
    :checkpoint_id,
    :checkpoint_type,
    :time,
    :tinker_path,
    :size_bytes,
    :public
  ]

  @type t :: %__MODULE__{
          checkpoint_id: String.t(),
          checkpoint_type: String.t(),
          time: String.t(),
          tinker_path: String.t(),
          size_bytes: integer() | nil,
          public: boolean()
        }
end
