Code.require_file("aoc.exs", __DIR__)

defmodule Day01 do
  def first(input), do: solve(input, :desc)
  def second(input), do: solve(input, :asc)

  defp solve(input, order) do
    input
    |> parse()
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_n, count} -> count end, order)
    |> Enum.take(3)
    |> Enum.map(fn {n, _count} -> n end)
    |> Enum.product()
  end

  defp parse(input), do: input |> String.split() |> Enum.map(&String.to_integer/1)
end

example = """
57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76
"""

AoC.check(Day01.first(example), 186_276, "first example")
AoC.check(Day01.second(example), 193_050, "second example")

AoC.run(1, Day01)
