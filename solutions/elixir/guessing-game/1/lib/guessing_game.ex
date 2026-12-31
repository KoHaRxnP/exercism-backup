defmodule GuessingGame do
  def compare(secret_number, guess \\ :no_guess) do
    cond do
      guess == :no_guess -> "Make a guess"
      secret_number == guess -> "Correct"
      abs(secret_number - guess) == 1 -> "So close"
      guess - secret_number > 1 -> "Too high"
      guess - secret_number < -1 -> "Too low"
      true -> "Make a guess"
    end
  end
end
