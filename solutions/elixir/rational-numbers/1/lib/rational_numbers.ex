defmodule RationalNumbers do
  @type rational :: {integer, integer}

  @doc """
  Add two rational numbers
  """
  @spec add(a :: rational, b :: rational) :: rational
  def add({a1, b1} = _a, {a2, b2} = _b) do
    {a1 * b2 + a2 * b1, b1 * b2}
    |> reduce()
  end

  @doc """
  Subtract two rational numbers
  """
  @spec subtract(a :: rational, b :: rational) :: rational
  def subtract({a1, b1} = _a, {a2, b2} = _b) do
    {a1 * b2 - a2 * b1, b1 * b2}
    |> reduce()
  end

  @doc """
  Multiply two rational numbers
  """
  @spec multiply(a :: rational, b :: rational) :: rational
  def multiply({a1, b1} = _a, {a2, b2} = _b) do
    {a1 * a2, b1 * b2}
    |> reduce()
  end

  @doc """
  Divide two rational numbers
  """
  @spec divide_by(num :: rational, den :: rational) :: rational
  def divide_by({a1, b1} = _num, {a2, b2} = _den) do
    {a1 * b2, a2 * b1}
    |> reduce()
  end

  @doc """
  Absolute value of a rational number
  """
  @spec abs(a :: rational) :: rational
  def abs({n, d} = _a) do
    {Kernel.abs(n), Kernel.abs(d)}
    |> reduce()
  end

  @doc """
  Exponentiation of a rational number by an integer
  """
  @spec pow_rational(a :: rational, n :: integer) :: rational
  def pow_rational({ra, rb} = _a, n) when n < 0 do
    Kernel.abs(n)
    |> (&({rb ** &1, ra ** &1})).()
    |> reduce()
  end

  def pow_rational({ra, rb} = _a, n) do
    {ra ** n, rb ** n}
    |> reduce()
  end

  defp root(p, q), do: p ** (1/q)

  @doc """
  Exponentiation of a real number by a rational number
  """
  @spec pow_real(x :: integer, n :: rational) :: float
  def pow_real(x, {na, nb} = _n) do
    root(x ** na, nb)
  end

  @doc """
  Reduce a rational number to its lowest terms
  """
  @spec reduce(a :: rational) :: rational
  def reduce({n, d} = _a) when d > 0 do
    {floor(n / Integer.gcd(d, n)), floor(d / Integer.gcd(d, n))}
  end

  def reduce({n, d} = _a) do
    {floor(n / Integer.gcd(d, n)) * -1, floor(d / Integer.gcd(d, n)) * -1}
  end
end
