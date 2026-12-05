import gleam/option.{type Option, None, Some}

import day_05/solution.{
  type Instruction, type Operation, Append, Backspace, Divide, Instruction,
  Multiply, Octal, Replace, run, solve,
}

pub fn append_test() {
  assert run([Instruction(Append, Some(5), None)]) == 5
  assert run([
      Instruction(Append, Some(3), None),
      Instruction(Append, Some(2), None),
    ])
    == 32
}

pub fn multiply_test() {
  assert run([Instruction(Multiply, Some(4), None)]) == 0
  assert run([
      Instruction(Append, Some(5), None),
      Instruction(Multiply, Some(3), None),
    ])
    == 15
}

pub fn divide_test() {
  assert run([
      Instruction(Append, Some(5), None),
      Instruction(Divide, Some(2), None),
    ])
    == 2
  assert run([
      Instruction(Append, Some(6), None),
      Instruction(Divide, Some(0), None),
    ])
    == 3
}

pub fn replace_test() {
  assert run([
      Instruction(Append, Some(5), None),
      Instruction(Replace, Some(5), Some(3)),
    ])
    == 3
  assert run([
      Instruction(Append, Some(5), None),
      Instruction(Append, Some(3), None),
      Instruction(Append, Some(5), None),
      Instruction(Replace, Some(5), Some(6)),
    ])
    == 636
}

pub fn octal_test() {
  assert run([
      Instruction(Append, Some(1), None),
      Instruction(Append, Some(2), None),
      Instruction(Append, Some(3), None),
      Instruction(Octal, None, None),
    ])
    == 173
  assert run([
      Instruction(Append, Some(1), None),
      Instruction(Append, Some(2), None),
      Instruction(Append, Some(3), None),
      Instruction(Octal, None, None),
      Instruction(Octal, None, None),
    ])
    == 255
}

pub fn backspace_test() {
  assert run([
      Instruction(Append, Some(1), None),
      Instruction(Append, Some(2), None),
      Instruction(Append, Some(3), None),
      Instruction(Backspace, None, None),
    ])
    == 12
  assert run([
      Instruction(Append, Some(1), None),
      Instruction(Append, Some(2), None),
      Instruction(Append, Some(3), None),
      Instruction(Backspace, None, None),
      Instruction(Backspace, None, None),
    ])
    == 1
}
