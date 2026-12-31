defmodule BirdCount do
  def today([]), do: nil
  def today([head | _tail] = _list), do: head

  def increment_day_count([]), do: [1]
  def increment_day_count([_head | tail] = list), do: [today(list) + 1 | tail]

  def has_day_without_birds?(list), do: 0 in list

  def total([]), do: 0
  def total([head | tail] = _list), do: head + total(tail)

  def busy_days([]), do: 0
  def busy_days([head | tail] = _list) when head >= 5, do: busy_days(tail) + 1
  def busy_days([_head | tail] = _list), do: busy_days(tail)
end
