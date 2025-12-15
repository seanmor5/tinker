defmodule Tinker.Types.SamplingParams do
  @moduledoc """
  Sampling parameters for generation.
  """
  @derive Jason.Encoder
  defstruct [
    :max_tokens,
    :seed,
    :stop,
    temperature: 1.0,
    top_k: -1,
    top_p: 1.0
  ]

  @type t :: %__MODULE__{
          max_tokens: integer() | nil,
          seed: integer() | nil,
          stop: String.t() | list(String.t()) | list(integer()) | nil,
          temperature: float(),
          top_k: integer(),
          top_p: float()
        }
end
