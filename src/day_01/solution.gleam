import gleam/dict
import gleam/int
import gleam/list
import gleam/order
import gleam/string

import common/types.{DayResult}

type Frequency {
  Frequency(number: Int, frequency: Int)
}

pub fn solve(input: String) -> types.DayResult {
  DayResult(part_1(input), part_2(input))
}

pub fn part_1(input: String) -> Int {
  input
  |> parse_numbers
  |> count_frequencies
  |> product_of_top_three(fn(a, b) { int.compare(b.frequency, a.frequency) })
}

pub fn part_2(input: String) -> Int {
  input
  |> parse_numbers
  |> count_frequencies
  |> product_of_top_three(fn(a, b) { int.compare(a.frequency, b.frequency) })
}

fn parse_numbers(input: String) -> List(Int) {
  input
  |> string.split("\n")
  |> list.map(string.trim)
  |> list.map(fn(line) {
    let assert Ok(value) = int.parse(line)
    value
  })
}

fn count_frequencies(numbers: List(Int)) -> dict.Dict(Int, Int) {
  list.fold(numbers, dict.new(), fn(counts, number) {
    case dict.get(counts, number) {
      Ok(count) -> dict.insert(counts, number, count + 1)
      Error(_) -> dict.insert(counts, number, 1)
    }
  })
}

fn product_of_top_three(
  counts: dict.Dict(Int, Int),
  compare_counts: fn(Frequency, Frequency) -> order.Order,
) -> Int {
  counts
  |> dict.to_list
  |> list.map(fn(pair) {
    let #(number, frequency) = pair
    Frequency(number: number, frequency: frequency)
  })
  |> list.sort(compare_counts)
  |> list.take(3)
  |> list.fold(1, fn(product, entry) { product * entry.number })
}
