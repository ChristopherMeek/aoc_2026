import common/types.{type DayResult, DayResult}
import day_07/parser
import day_07/types as day_types
import gleam/dict
import gleam/int
import gleam/list
import gleam/string

pub fn solve(input: String) -> DayResult {
  let #(p1, p2) = part_1(input)
  let #(p3, p4) = part_2(input)

  DayResult(
    "(" <> int.to_string(p1) <> "," <> int.to_string(p2) <> ")",
    "(" <> int.to_string(p3) <> "," <> int.to_string(p4) <> ")",
  )
}

pub fn part_1(input: String) -> #(Int, Int) {
  let instructions = parser.parse(input)

  calculate_location(instructions, "SHOVEL")
}

pub fn calculate_location(
  instructions: dict.Dict(String, day_types.Instruction),
  node: String,
) -> #(Int, Int) {
  case dict.get(instructions, node) {
    Error(_) -> #(0, 0)
    Ok(instruction) ->
      case instruction {
        day_types.Location(x, y) -> {
          #(x, y)
        }
        day_types.Move(x, y, from) -> {
          let #(from_x, from_y) = calculate_location(instructions, from)
          #(from_x + x, from_y + y)
        }
        day_types.Between(left, right) -> {
          let #(left_x, left_y) = calculate_location(instructions, left)
          let #(right_x, right_y) = calculate_location(instructions, right)
          #({ left_x + right_x } / 2, { left_y + right_y } / 2)
        }
      }
  }
}

pub fn part_2(input: String) -> #(Int, Int) {
  todo
}
