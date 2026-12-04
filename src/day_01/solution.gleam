import common/input
import gleam/dict
import gleam/int
import gleam/list
import gleam/order

import common/enum.{frequencies}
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
  |> frequencies
  |> product_of_top_three(fn(a, b) { int.compare(b.frequency, a.frequency) })
}

pub fn part_2(input: String) -> Int {
  input
  |> parse_numbers
  |> frequencies
  |> product_of_top_three(fn(a, b) { int.compare(a.frequency, b.frequency) })
}

fn parse_numbers(input: String) -> List(Int) {
  input
  |> input.lines
  |> list.map(fn(line) {
    let assert Ok(value) = int.parse(line)
    value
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
  |> list.map(fn(f) { f.number })
  |> int.product
}
