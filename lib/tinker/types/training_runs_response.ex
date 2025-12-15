defmodule Tinker.Types.TrainingRunsResponse do
  @moduledoc """
  Response containing a list of training runs.
  """
  alias Tinker.Types.{TrainingRun, Cursor}

  @derive Jason.Encoder
  defstruct [
    :training_runs,
    :cursor
  ]

  @type t :: %__MODULE__{
          training_runs: list(TrainingRun.t()),
          cursor: Cursor.t()
        }
end
