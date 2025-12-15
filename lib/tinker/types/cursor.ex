defmodule Tinker.Types.Cursor do
  @moduledoc """
  Pagination cursor information.
  """
  @derive Jason.Encoder
  defstruct [
    :offset,
    :limit,
    :total_count
  ]

  @type t :: %__MODULE__{
          offset: integer(),
          limit: integer(),
          total_count: integer()
        }
end
