Mix.install([{:req, "~> 0.5"}])

defmodule AoC do
  @year 2026

  @doc "Checks a result against the puzzle's example answer. Stops the script on a mismatch."
  def check(actual, expected, label \\ "example") do
    if actual == expected do
      IO.puts(IO.ANSI.green() <> "✓ #{label}: #{inspect(actual)}" <> IO.ANSI.reset())
    else
      IO.puts(
        IO.ANSI.red() <>
          "✗ #{label}: expected #{inspect(expected)}, got #{inspect(actual)}" <> IO.ANSI.reset()
      )

      System.halt(1)
    end
  end

  @doc "Runs first/second of `mod` on the real input for `day`, skipping parts not defined yet."
  def run(day, mod) do
    input = input(day)

    for part <- [:first, :second], function_exported?(mod, part, 1) do
      {micros, result} = :timer.tc(mod, part, [input])
      IO.puts("#{part}: #{inspect(result)}  (#{format_time(micros)})")
    end
  end

  defp format_time(us) when us < 1_000, do: "#{us}µs"
  defp format_time(us), do: "#{Float.round(us / 1_000, 1)}ms"

  @doc "Returns the real input for `day`, downloading it once and caching it in inputs/."
  def input(day) do
    path = Path.join(__DIR__, "inputs/#{String.pad_leading("#{day}", 2, "0")}.txt")

    if File.exists?(path) do
      File.read!(path)
    else
      body =
        Req.get!("https://adventofcode.com/#{@year}/day/#{day}/input",
          headers: [
            cookie: "session=#{System.fetch_env!("AOC_SESSION")}",
            user_agent: "github.com/cgarvis/advent-of-code"
          ],
          # Raise on 4xx/5xx so an error page never gets cached as the input.
          http_errors: :raise
        ).body

      File.mkdir_p!(Path.dirname(path))
      File.write!(path, body)
      body
    end
  end
end
