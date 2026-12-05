import atto
import atto/ops
import atto/text
import atto/text_util

import gleam/option.{None, Some}

import day_05/solution.{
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

fn instruction_parser() {
  text_util.ws(
    ops.choice([
      replace_parser(),
      multiply_parser(),
      divide_parser(),
      octal_parser(),
      backspace_parser(),
      append_parser(),
    ]),
  )
}

fn append_parser() {
  atto.map(
    ops.between(atto.token("["), text_util.decimal(), atto.token("]")),
    fn(value) { Instruction(Append, Some(value), None) },
  )
}

fn multiply_parser() {
  atto.map(
    ops.between(atto.token("[*"), text_util.decimal(), atto.token("]")),
    fn(value) { Instruction(Multiply, Some(value), None) },
  )
}

fn divide_parser() {
  atto.map(
    ops.between(atto.token("[/"), text_util.decimal(), atto.token("]")),
    fn(value) { Instruction(Divide, Some(value), None) },
  )
}

fn replacement_values() {
  use from <- atto.do(text_util.decimal())
  use <- atto.drop(text.match("->"))
  use to <- atto.do(text_util.decimal())

  atto.pure(#(from, to))
}

fn replace_parser() {
  atto.map(
    ops.between(atto.token("["), replacement_values(), atto.token("]")),
    fn(pair) {
      let #(from, to) = pair
      Instruction(Replace, Some(from), Some(to))
    },
  )
}

fn octal_parser() {
  atto.map(atto.token("[oct]"), fn(_) { Instruction(Octal, None, None) })
}

fn backspace_parser() {
  atto.map(atto.token("[bksp]"), fn(_) { Instruction(Backspace, None, None) })
}
