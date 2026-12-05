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
