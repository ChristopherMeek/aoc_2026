import common/input
import gleam/dict
import gleam/int
import gleam/list
import gleam/order

import common/enum.{type Frequency, frequencies, to_frequencies}
import common/types.{type DayResult, DayResult}

pub fn solve(input: String) -> DayResult {
  DayResult(part_1(input), part_2(input))
}

pub fn part_1(input: String) -> Int {
  input
  |> input.lines
  |> input.to_ints
  |> frequencies
  |> product_of_first_three(by_frequency_descending)
}

pub fn part_2(input: String) -> Int {
  input
  |> input.lines
  |> input.to_ints
  |> frequencies
  |> product_of_first_three(by_frequency_ascending)
}

fn product_of_first_three(
  frequency_map: dict.Dict(Int, Int),
  compare_frequencies: fn(Frequency(Int), Frequency(Int)) -> order.Order,
) -> Int {
  frequency_map
  |> to_frequencies
  |> list.sort(compare_frequencies)
  |> list.take(3)
  |> list.map(fn(f) { f.value })
  |> int.product
}

fn by_frequency_descending(
  a: Frequency(Int),
  b: Frequency(Int),
) -> order.Order {
  int.compare(b.frequency, a.frequency)
}

fn by_frequency_ascending(a: Frequency(Int), b: Frequency(Int)) -> order.Order {
  int.compare(a.frequency, b.frequency)
}
