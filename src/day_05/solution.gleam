import common/types.{type DayResult, DayResult}
import gleam/list
import gleam/option.{type Option, None, Some}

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
      Instruction(Replace, Some(_old), Some(_new)) -> acc
      Instruction(Octal, None, None) -> acc
      Instruction(Backspace, None, None) -> acc
      _ -> acc
    }
  })
}
