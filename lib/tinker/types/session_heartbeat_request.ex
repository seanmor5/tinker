defmodule Tinker.Types.SessionHeartbeatRequest do
  @moduledoc """
  Request to send a session heartbeat.
  """
  @derive Jason.Encoder
  defstruct [
    :session_id
  ]

  @type t :: %__MODULE__{
          session_id: String.t()
        }
end
