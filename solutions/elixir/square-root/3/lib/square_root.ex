defmodule SquareRoot do
  @doc """
  Calculate the integer square root of a positive integer
  """
  @spec calculate(radicand :: pos_integer) :: pos_integer
  def calculate(radicand) do
    calculate(radicand, 1, radicand)
  end

  defp calculate(radicand, lowest, highest) do
    middle = lowest + floor_div(highest - lowest, 2)
    case middle ** 2 do
      ^radicand -> middle
      m when m < radicand -> calculate(radicand, middle + 1, highest)
      _ -> calculate(radicand, lowest, middle - 1)
    end
  end

  defp floor_div(a, b) when a >= 0 and b > 0, do: floor_div(a, b, 0)

  defp floor_div(a, b, count) do
    floor_div(a - b, b, count + 1)
  end

  defp floor_div(_, _, count), do: count
end
