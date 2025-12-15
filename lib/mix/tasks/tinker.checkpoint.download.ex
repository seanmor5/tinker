defmodule Mix.Tasks.Tinker.Checkpoint.Download do
  @moduledoc """
  Gets the download URL for a checkpoint.

      $ mix tinker.checkpoint.download RUN_ID CHECKPOINT_ID
  """
  use Mix.Task

  def run(args) do
    Mix.Task.run("app.start")
    {_opts, parsed_args, _} = OptionParser.parse(args, strict: [])
    case parsed_args do
      [run_id, checkpoint_id] ->
        client = Tinker.Client.new()

        case Tinker.get_checkpoint_archive_url(client, run_id, checkpoint_id) do
          {:ok, %{"url" => url}} ->
            IO.puts("Download URL:")
            IO.puts(url)

          {:error, reason} ->
            IO.puts(:stderr, "Error: #{inspect(reason)}")
            System.halt(1)
        end

      _ ->
        IO.puts(:stderr, "Usage: mix tinker.checkpoint.download RUN_ID CHECKPOINT_ID")
        System.halt(1)
    end
  end
end
