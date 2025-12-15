defmodule Tinker.Types.LoraConfig do
  @moduledoc """
  Configuration for LoRA adapters.
  """
  @derive Jason.Encoder
  defstruct [
    :rank,
    :seed,
    train_unembed: true,
    train_mlp: true,
    train_attn: true
  ]

  @type t :: %__MODULE__{
          rank: integer(),
          seed: integer() | nil,
          train_unembed: boolean(),
          train_mlp: boolean(),
          train_attn: boolean()
        }
end
