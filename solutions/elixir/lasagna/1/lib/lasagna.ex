defmodule Lasagna do
  def expected_minutes_in_oven, do: 40

  def remaining_minutes_in_oven(p), do: expected_minutes_in_oven() - p

  def preparation_time_in_minutes(number_of_layer), do: 2 * number_of_layer

  def total_time_in_minutes(number_of_layer, p), do:
    preparation_time_in_minutes(number_of_layer) + p

  def alarm, do: "Ding!"
end
