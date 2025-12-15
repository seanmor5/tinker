defmodule Mix.Tasks.Tinker.Checkpoint.List do
  @moduledoc """
  Lists checkpoints for a training run.

      $ mix tinker.checkpoint.list RUN_ID
  """
  use Mix.Task

  def run(args) do
    Mix.Task.run("app.start")
    {_opts, parsed_args, _} = OptionParser.parse(args, strict: [])
    case parsed_args do
      [run_id] ->
        client = Tinker.Client.new()

        case Tinker.list_checkpoints(client, run_id) do
          {:ok, %{"checkpoints" => checkpoints}} ->
            IO.puts("Found #{length(checkpoints)} checkpoints for run #{run_id}")
            IO.puts(String.duplicate("-", 80))
            IO.puts(String.pad_trailing("ID", 40) <> String.pad_trailing("Type", 15) <> "Time")
            IO.puts(String.duplicate("-", 80))

            Enum.each(checkpoints, fn cp ->
              id = String.pad_trailing(cp["checkpoint_id"], 40)
              type = String.pad_trailing(cp["checkpoint_type"], 15)
              time = cp["time"]
              IO.puts("#{id}#{type}#{time}")
            end)

          {:error, reason} ->
            IO.puts(:stderr, "Error: #{inspect(reason)}")
            System.halt(1)
        end

      _ ->
        IO.puts(:stderr, "Usage: mix tinker.checkpoint.list RUN_ID")
        System.halt(1)
    end
  end
end
