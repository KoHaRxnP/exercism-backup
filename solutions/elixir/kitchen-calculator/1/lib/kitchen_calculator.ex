defmodule KitchenCalculator do
  def get_volume({_, num} = _volume_pair) do
    num
  end

  def to_milliliter({:cup, num} = _volume_pair) do
    {:milliliter, 240 * num}
  end

  def to_milliliter({:fluid_ounce, num} = _volume_pair) do
    {:milliliter, 30 * num}
  end

  def to_milliliter({:teaspoon, num} = _volume_pair) do
    {:milliliter, 5 * num}
  end

  def to_milliliter({:tablespoon, num} = _volume_pair) do
    {:milliliter, 15 * num}
  end

  def to_milliliter({:milliliter, _} = volume_pair) do
    volume_pair
  end

  def from_milliliter({:milliliter, num} = _volume_pair, :cup = unit) do
    {unit, num / 240}
  end

  def from_milliliter({:milliliter, num} = _volume_pair, :fluid_ounce = unit) do
    {unit, num / 30}
  end

  def from_milliliter({:milliliter, num} = _volume_pair, :teaspoon = unit) do
    {unit, num / 5}
  end

  def from_milliliter({:milliliter, num} = _volume_pair, :tablespoon = unit) do
    {unit, num / 15}
  end

  def from_milliliter({:milliliter, num} = _volume_pair, :milliliter = unit) do
    {unit, num}
  end

  def convert(volume_pair, unit) do
    from_milliliter(to_milliliter(volume_pair), unit)
  end
end
