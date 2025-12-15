defmodule Tinker.Types.ModelInput do
  @moduledoc """
  Sequence of input chunks.
  """
  alias Tinker.Types.EncodedTextChunk

  @derive Jason.Encoder
  defstruct [
    :chunks
  ]

  @type t :: %__MODULE__{
          chunks: list(EncodedTextChunk.t() | map())
        }

  @doc """
  Create a ModelInput from a list of ints (tokens).
  """
  def from_ints(tokens) do
    %__MODULE__{
      chunks: [%EncodedTextChunk{tokens: tokens}]
    }
  end
end
