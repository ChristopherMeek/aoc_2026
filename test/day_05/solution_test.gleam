import gleam/option.{None, Some}

import day_05/solution.{part_1, part_2, run}
import day_05/types.{
  Append, Backspace, Divide, Instruction, Multiply, Octal, Replace,
}

pub fn append_test() {
  assert run([Instruction(Append, Some(5), None)], 0) == 5
  assert run(
      [
        Instruction(Append, Some(3), None),
        Instruction(Append, Some(2), None),
      ],
      0,
    )
    == 32
}

pub fn multiply_test() {
  assert run([Instruction(Multiply, Some(4), None)], 0) == 0
  assert run(
      [
        Instruction(Append, Some(5), None),
        Instruction(Multiply, Some(3), None),
      ],
      0,
    )
    == 15
}

pub fn divide_test() {
  assert run(
      [
        Instruction(Append, Some(5), None),
        Instruction(Divide, Some(2), None),
      ],
      0,
    )
    == 2
  assert run(
      [
        Instruction(Append, Some(6), None),
        Instruction(Divide, Some(2), None),
      ],
      0,
    )
    == 3
}

pub fn replace_test() {
  assert run(
      [
        Instruction(Append, Some(5), None),
        Instruction(Replace, Some(5), Some(3)),
      ],
      0,
    )
    == 3
  assert run(
      [
        Instruction(Append, Some(5), None),
        Instruction(Append, Some(3), None),
        Instruction(Append, Some(5), None),
        Instruction(Replace, Some(5), Some(6)),
      ],
      0,
    )
    == 636
}

pub fn octal_test() {
  assert run(
      [
        Instruction(Append, Some(1), None),
        Instruction(Append, Some(2), None),
        Instruction(Append, Some(3), None),
        Instruction(Octal, None, None),
      ],
      0,
    )
    == 173
  assert run(
      [
        Instruction(Append, Some(1), None),
        Instruction(Append, Some(2), None),
        Instruction(Append, Some(3), None),
        Instruction(Octal, None, None),
        Instruction(Octal, None, None),
      ],
      0,
    )
    == 255
}

pub fn backspace_test() {
  assert run(
      [
        Instruction(Append, Some(1), None),
        Instruction(Append, Some(2), None),
        Instruction(Append, Some(3), None),
        Instruction(Backspace, None, None),
      ],
      0,
    )
    == 12
  assert run(
      [
        Instruction(Append, Some(1), None),
        Instruction(Append, Some(2), None),
        Instruction(Append, Some(3), None),
        Instruction(Backspace, None, None),
        Instruction(Backspace, None, None),
      ],
      0,
    )
    == 1
}

pub fn part_1_test() {
  assert part_1("[9] [*9] [/2] [1->9] [oct] [bksp]") == 4268
}

pub fn part_2_test() {
  assert part_2("[9] [*9] [/2] [1->9] [oct] [bksp]") == 35_332_647
}
