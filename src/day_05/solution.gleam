import common/types.{type DayResult, DayResult}
import gleam/option.{type Option}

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
  0
}
