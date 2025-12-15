defmodule Tinker.Types.CreateModelRequest do
  @moduledoc """
  Request to create a new model.
  """
  alias Tinker.Types.LoraConfig

  @derive Jason.Encoder
  defstruct [
    :session_id,
    :model_seq_id,
    :base_model,
    :user_metadata,
    :lora_config,
    type: "create_model"
  ]

  @type t :: %__MODULE__{
          session_id: String.t(),
          model_seq_id: integer(),
          base_model: String.t(),
          user_metadata: map() | nil,
          lora_config: LoraConfig.t() | nil,
          type: String.t()
        }
end
