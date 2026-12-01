import gleam/dict
import gleam/int
import gleam/list
import gleam/order
import gleam/string

pub fn solve(input: String) -> #(Int, Int) {
  #(part_1(input), part_2(input))
}

pub fn part_1(input: String) -> Int {
  input
  |> parse_numbers
  |> count_frequencies
  |> product_of_top_three(fn(a, b) { int.compare(b.1, a.1) })
}

pub fn part_2(input: String) -> Int {
  input
  |> parse_numbers
  |> count_frequencies
  |> product_of_top_three(fn(a, b) { int.compare(a.1, b.1) })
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
  compare_counts: fn(#(Int, Int), #(Int, Int)) -> order.Order,
) -> Int {
  counts
  |> dict.to_list
  |> list.sort(compare_counts)
  |> list.take(3)
  |> list.fold(1, fn(product, pair) { product * pair.0 })
}
