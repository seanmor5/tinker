defmodule Tinker.Types.CreateSessionRequest do
  @moduledoc """
  Request to create a new session.
  """
  @derive Jason.Encoder
  defstruct [
    :tags,
    :user_metadata,
    :sdk_version,
    type: "create_session"
  ]

  @type t :: %__MODULE__{
          tags: list(String.t()),
          user_metadata: map() | nil,
          sdk_version: String.t(),
          type: String.t()
        }
end
