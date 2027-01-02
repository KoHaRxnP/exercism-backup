defmodule NameBadge do
  def print(id, name, department) do
    if department do
      name_and_department = "#{name} - #{department |> String.upcase()}"
      if id do
        "[#{id}] - #{name_and_department}"
      else
        name_and_department
      end
    else
      name_and_department = "#{name} - OWNER"
      if id do
        "[#{id}] - #{name_and_department}"
      else
        name_and_department
      end
    end
  end
end
