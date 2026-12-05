import common/types.{type DayResult, DayResult}
import gleam/int
import gleam/list
import gleam/option.{type Option, None, Some}
import gleam/result
import gleam/string

pub type Operation {
  Append
  Multiply
  Divide
  Replace
  Octal
  Backspace
}

pub type Instruction {
  Instruction(
    operation: Operation,
    value: Option(Int),
    replacement: Option(Int),
  )
}

pub fn solve(_input: String) -> DayResult {
  DayResult(0, 0)
}

pub fn run(programme: List(Instruction)) -> Int {
  programme
  |> list.fold(0, fn(acc, instruction) {
    case instruction {
      Instruction(Append, Some(value), _) -> acc * 10 + value
      Instruction(Multiply, Some(value), _) -> acc * value
      Instruction(Divide, Some(value), _) -> acc / value
      Instruction(Replace, Some(old), Some(new)) ->
        int.to_string(acc)
        |> string.replace(int.to_string(old), int.to_string(new))
        |> int.parse
        |> result.unwrap(0)
      Instruction(Octal, None, None) ->
        int.to_base8(acc) |> int.parse |> result.unwrap(0)
      Instruction(Backspace, None, None) -> acc / 10
      _ -> acc
    }
  })
}
