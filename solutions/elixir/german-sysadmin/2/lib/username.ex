defmodule Username do
  def sanitize([]), do: ~c""
  def sanitize([head | tail] = _username) do
    sanitized = case head do
      head when (?a <= head and head <= ?z) or head == ?_ -> [head]
      ?ä -> ~c"ae"
      ?ö -> ~c"oe"
      ?ü -> ~c"ue"
      ?ß -> ~c"ss"
      _ -> []
    end
    sanitized ++ sanitize(tail)
  end
end
