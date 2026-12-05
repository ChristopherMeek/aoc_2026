import atto
import atto/ops
import atto/text
import atto/text_util

import gleam/option.{None, Some}

import day_05/types.{
  Append, Backspace, Divide, Instruction, Multiply, Octal, Replace,
}

pub fn parse(input: String) {
  atto.run(instructions_parser(), text.new(input), Nil)
}

fn instructions_parser() {
  use <- atto.drop(text_util.spaces())

  use instructions <- atto.do(ops.many(instruction_parser()))

  use <- atto.drop(atto.eof())

  atto.pure(instructions)
}

// atto's choice only tries the next alternative when no input was consumed,
// so the opening bracket is consumed once and the alternatives start after it.
fn instruction_parser() {
  text_util.ws(ops.between(
    atto.token("["),
    ops.choice([
      multiply_parser(),
      divide_parser(),
      octal_parser(),
      backspace_parser(),
      number_parser(),
    ]),
    atto.token("]"),
  ))
}

fn multiply_parser() {
  use <- atto.drop(atto.token("*"))
  use value <- atto.do(text_util.decimal())

  atto.pure(Instruction(Multiply, Some(value), None))
}

fn divide_parser() {
  use <- atto.drop(atto.token("/"))
  use value <- atto.do(text_util.decimal())

  atto.pure(Instruction(Divide, Some(value), None))
}

fn octal_parser() {
  use <- atto.drop(text.match("oct"))

  atto.pure(Instruction(Octal, None, None))
}

fn backspace_parser() {
  use <- atto.drop(text.match("bksp"))

  atto.pure(Instruction(Backspace, None, None))
}

// A bare number is an append; a number followed by "->" is a replace.
fn number_parser() {
  use value <- atto.do(text_util.decimal())

  ops.choice([
    {
      use <- atto.drop(text.match("->"))
      use to <- atto.do(text_util.decimal())

      atto.pure(Instruction(Replace, Some(value), Some(to)))
    },
    atto.pure(Instruction(Append, Some(value), None)),
  ])
}
