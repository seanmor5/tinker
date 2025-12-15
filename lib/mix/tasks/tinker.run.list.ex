defmodule Mix.Tasks.Tinker.Run.List do
  @moduledoc """
  Lists training runs.

      $ mix tinker.run.list [--limit 20]
  """
  use Mix.Task

  def run(args) do
    Mix.Task.run("app.start")
    {opts, _, _} = OptionParser.parse(args, strict: [limit: :integer])
    limit = Keyword.get(opts, :limit, 20)

    client = Tinker.Client.new()

    case Tinker.list_training_runs(client, limit: limit) do
      {:ok, %{"training_runs" => runs, "cursor" => cursor}} ->
        IO.puts("Found #{length(runs)} runs (Total: #{cursor["total_count"]})")
        IO.puts(String.duplicate("-", 80))

        IO.puts(
          String.pad_trailing("Run ID", 30) <> String.pad_trailing("Base Model", 20) <> "Owner"
        )

        IO.puts(String.duplicate("-", 80))

        Enum.each(runs, fn run ->
          id = String.pad_trailing(run["training_run_id"], 30)
          base = String.pad_trailing(run["base_model"], 20)
          owner = run["model_owner"]
          IO.puts("#{id}#{base}#{owner}")
        end)

      {:error, reason} ->
        IO.puts(:stderr, "Error: #{inspect(reason)}")
        System.halt(1)
    end
  end
end
