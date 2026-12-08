import common/types.{type DayResult, DayResult}
import gleam/dict
import gleam/int
import gleam/list.{Continue, Stop}
import gleam/string

pub fn solve(input: String) -> DayResult {
  DayResult(int.to_string(part_1(input)), int.to_string(part_2(input)))
}

pub fn part_1(input: String) -> Int {
  input
  |> string.split("\n")
  |> list.map(string.trim)
  |> list.map(fn(line) { line |> string.to_graphemes })
  |> shortest_instructions
  |> int.sum
}

pub fn part_2(input: String) -> Int {
  input
  |> string.replace("\n", "")
  |> string.replace("\r", "")
  |> string.trim
  |> string.to_graphemes
  |> try_instruction_length(1)
}

pub fn shortest_instructions(barcode: List(List(String))) -> List(Int) {
  barcode
  |> list.map(fn(barcode) { try_instruction_length(barcode, 1) })
}

pub fn try_instruction_length(barcode: List(String), length: Int) -> Int {
  case check_instruction_length(barcode, length) {
    #(_, True) -> length
    #(_, False) -> try_instruction_length(barcode, length + 1)
  }
}

pub fn check_instruction_length(
  barcode: List(String),
  length: Int,
) -> #(dict.Dict(Int, String), Bool) {
  let indexed_barcode =
    list.index_map(barcode, fn(char, index) { #(char, index) })

  list.fold_until(indexed_barcode, #(dict.new(), True), fn(state, item) {
    let #(slots, _) = state
    let #(char, index) = item

    case char {
      "?" -> Continue(state)
      _ -> {
        let slot = index % length
        case dict.get(slots, slot) {
          Ok(existing) -> {
            case existing == char {
              True -> Continue(state)
              False -> Stop(#(slots, False))
            }
          }
          Error(_) -> Continue(#(dict.insert(slots, slot, char), True))
        }
      }
    }
  })
}
