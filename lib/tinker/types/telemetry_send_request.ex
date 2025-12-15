defmodule Tinker.Types.TelemetrySendRequest do
  @moduledoc """
  Request to send telemetry.
  """
  @derive Jason.Encoder
  defstruct [
    :events,
    :session_id
  ]

  @type t :: %__MODULE__{
          events: list(map()),
          session_id: String.t() | nil
        }
end
