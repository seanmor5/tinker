defmodule Tinker.Types.FutureRetrieveRequest do
  @moduledoc """
  Request to retrieve a future.
  """
  @derive Jason.Encoder
  defstruct [
    :request_id,
    :model_id
  ]

  @type t :: %__MODULE__{
          request_id: String.t(),
          model_id: String.t() | nil
        }
end
