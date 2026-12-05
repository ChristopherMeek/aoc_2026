import gleam/option.{None, Some}

import common/input
import day_05/parser.{parse}
import day_05/types.{
  Append, Backspace, Divide, Instruction, Multiply, Octal, Replace,
}

pub fn parse_append_test() {
  assert parse("[9]") == Ok([Instruction(Append, Some(9), None)])
}

pub fn parse_multi_digit_append_test() {
  assert parse("[123]") == Ok([Instruction(Append, Some(123), None)])
}

pub fn parse_multiply_test() {
  assert parse("[*11]") == Ok([Instruction(Multiply, Some(11), None)])
}

pub fn parse_divide_test() {
  assert parse("[/7]") == Ok([Instruction(Divide, Some(7), None)])
}

pub fn parse_replace_test() {
  assert parse("[1->9]") == Ok([Instruction(Replace, Some(1), Some(9))])
}

pub fn parse_octal_test() {
  assert parse("[oct]") == Ok([Instruction(Octal, None, None)])
}

pub fn parse_backspace_test() {
  assert parse("[bksp]") == Ok([Instruction(Backspace, None, None)])
}

pub fn parse_empty_test() {
  assert parse("") == Ok([])
}

pub fn parse_example_test() {
  assert parse("[9] [*9] [/2] [1->9] [oct] [bksp]")
    == Ok([
      Instruction(Append, Some(9), None),
      Instruction(Multiply, Some(9), None),
      Instruction(Divide, Some(2), None),
      Instruction(Replace, Some(1), Some(9)),
      Instruction(Octal, None, None),
      Instruction(Backspace, None, None),
    ])
}

pub fn parse_ignores_surrounding_whitespace_test() {
  assert parse("  [9]  \n [oct]\n")
    == Ok([Instruction(Append, Some(9), None), Instruction(Octal, None, None)])
}

pub fn parse_invalid_input_test() {
  let assert Error(_) = parse("[abc]")
  let assert Error(_) = parse("[9] oops")
  let assert Error(_) = parse("[9")
}

pub fn parse_puzzle_input_test() {
  let assert Ok(text) = input.read("src/day_05/input.txt")

  assert parse(text)
    == Ok([
      Instruction(Replace, Some(1), Some(9)),
      Instruction(Octal, None, None),
      Instruction(Multiply, Some(9), None),
      Instruction(Append, Some(3), None),
      Instruction(Replace, Some(0), Some(9)),
      Instruction(Backspace, None, None),
      Instruction(Divide, Some(2), None),
      Instruction(Multiply, Some(8), None),
      Instruction(Append, Some(7), None),
    ])
}
