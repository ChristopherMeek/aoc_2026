import common/input
import gleam/int
import gleam/list
import gleam/order

import common/frequencies.{type Frequency}
import common/types.{type DayResult, DayResult}

pub fn solve(input: String) -> DayResult {
  let frequencies =
    input
    |> input.lines
    |> input.to_ints
    |> frequencies.from_list
    |> frequencies.to_list

  DayResult(
    int.to_string(product_of_first_three(frequencies, by_frequency_descending)),
    int.to_string(product_of_first_three(frequencies, by_frequency_ascending)),
  )
}

fn product_of_first_three(
  frequencies: List(Frequency(Int)),
  compare_frequencies: fn(Frequency(Int), Frequency(Int)) -> order.Order,
) -> Int {
  frequencies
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
