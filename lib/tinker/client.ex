defmodule Tinker.Client do
  @moduledoc """
  Client struct for the Tinker API.
  """

  @type t :: %__MODULE__{
          api_key: String.t(),
          base_url: String.t()
        }

  defstruct [:api_key, :base_url]

  @doc """
  Creates a new Tinker client.

  ## Options

    * `:api_key` - The API key for authentication. Defaults to `TINKER_API_KEY` environment variable.
    * `:base_url` - The base URL for the API. Defaults to `TINKER_BASE_URL` environment variable or "https://tinker.thinkingmachines.dev/services/tinker-prod".
  """
  @spec new(keyword()) :: t()
  def new(opts \\ []) do
    api_key = Keyword.get(opts, :api_key) || System.get_env("TINKER_API_KEY")

    base_url =
      Keyword.get(opts, :base_url) || System.get_env("TINKER_BASE_URL") ||
        "https://tinker.thinkingmachines.dev/services/tinker-prod"

    if is_nil(api_key) do
      raise ArgumentError,
            "API key is required. Pass it as an option or set TINKER_API_KEY environment variable."
    end

    %__MODULE__{
      api_key: api_key,
      base_url: base_url
    }
  end
end
