defmodule Mix.Tasks.Tinker.Run.Info do
  @moduledoc """
  Shows details of a specific training run.

      $ mix tinker.run.info RUN_ID
  """
  use Mix.Task

  def run(args) do
    Mix.Task.run("app.start")
    {_opts, parsed_args, _} = OptionParser.parse(args, strict: [])
    case parsed_args do
      [run_id] ->
        client = Tinker.Client.new()

        case Tinker.get_training_run(client, run_id) do
          {:ok, run} ->
            IO.puts("Training Run: #{run["training_run_id"]}")
            IO.puts("Base Model: #{run["base_model"]}")
            IO.puts("Owner: #{run["model_owner"]}")

            IO.puts(
              "LoRA: #{if run["is_lora"], do: "Yes (Rank #{run["lora_rank"]})", else: "No"}"
            )

            IO.puts("Last Update: #{run["last_request_time"]}")
            IO.puts("Status: #{if run["corrupted"], do: "Failed", else: "Active"}")

            if run["last_checkpoint"] do
              IO.puts("\nLast Training Checkpoint:")
              IO.puts("  ID: #{run["last_checkpoint"]["checkpoint_id"]}")
              IO.puts("  Time: #{run["last_checkpoint"]["time"]}")
            end

          {:error, reason} ->
            IO.puts(:stderr, "Error: #{inspect(reason)}")
            System.halt(1)
        end

      _ ->
        IO.puts(:stderr, "Usage: mix tinker.run.info RUN_ID")
        System.halt(1)
    end
  end
end
