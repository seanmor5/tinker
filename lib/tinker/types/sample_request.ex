defmodule Tinker.Types.SampleRequest do
  @moduledoc """
  Request to generate samples.
  """
  alias Tinker.Types.{ModelInput, SamplingParams}

  @derive Jason.Encoder
  defstruct [
    :prompt,
    :sampling_params,
    :base_model,
    :model_path,
    :sampling_session_id,
    :seq_id,
    :prompt_logprobs,
    num_samples: 1,
    topk_prompt_logprobs: 0,
    type: "sample"
  ]

  @type t :: %__MODULE__{
          prompt: ModelInput.t(),
          sampling_params: SamplingParams.t(),
          base_model: String.t() | nil,
          model_path: String.t() | nil,
          sampling_session_id: String.t() | nil,
          seq_id: integer() | nil,
          prompt_logprobs: boolean() | nil,
          num_samples: integer(),
          topk_prompt_logprobs: integer(),
          type: String.t()
        }
end
