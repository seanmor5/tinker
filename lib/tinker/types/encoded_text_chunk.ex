defmodule Tinker.Types.EncodedTextChunk do
  @moduledoc """
  Chunk of encoded text (tokens).
  """
  @derive Jason.Encoder
  defstruct [
    :tokens,
    type: "encoded_text"
  ]

  @type t :: %__MODULE__{
          tokens: list(integer()),
          type: String.t()
        }
end
