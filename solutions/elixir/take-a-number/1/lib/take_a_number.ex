defmodule TakeANumber do
  defp loop(status \\ 0)
  defp loop(nil), do: :stop
  defp loop(status) do
      receive do
        {:report_state, pid} -> send(pid, status)
        {:take_a_number, pid} -> send(pid, status + 1)
        :stop -> nil
        _ -> status
      end
      |> loop()
  end

  def start() do
    spawn(&loop/0)
  end
end
