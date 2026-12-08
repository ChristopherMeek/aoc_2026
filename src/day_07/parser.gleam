import common/input
import day_07/types.{type Instruction}
import gleam/dict
import gleam/int
import gleam/list
import gleam/result
import party

pub fn parse(input: String) -> dict.Dict(String, Instruction) {
  parse_list(input)
  |> dict.from_list
}

pub fn parse_list(input: String) {
  input
  |> input.lines
  |> list.map(fn(line) {
    party.go(instruction_parser(), line)
    |> result.unwrap(#("", types.Location(x: 0, y: 0)))
  })
}

fn instruction_parser() {
  party.choice([location_parser(), move_parser(), between_parser()])
}

fn location_parser() {
  use node <- party.do(node_parser())
  use <- party.drop(party.string(" is at "))
  use x <- party.do(signed_int_parser())
  use <- party.drop(party.char(","))
  use y <- party.do(signed_int_parser())

  party.return(#(node, types.Location(x: x, y: y)))
}

fn move_parser() {
  use node <- party.do(node_parser())
  use <- party.drop(party.string(" is "))
  use x <- party.do(signed_int_parser())
  use <- party.drop(party.char(","))
  use y <- party.do(signed_int_parser())
  use <- party.drop(party.string(" from "))
  use from <- party.do(node_parser())

  party.return(#(node, types.Move(x: x, y: y, from: from)))
}

fn between_parser() {
  use node <- party.do(node_parser())
  use <- party.drop(party.string(" is between "))
  use left <- party.do(node_parser())
  use <- party.drop(party.string(" and "))
  use right <- party.do(node_parser())

  party.return(#(node, types.Between(left: left, right: right)))
}

fn node_parser() -> party.Parser(String, Nil) {
  party.many1_concat(party.uppercase_letter())
}

fn signed_int_parser() -> party.Parser(Int, Nil) {
  use sign <- party.do(
    party.perhaps(party.either(party.char("+"), party.char("-"))),
  )
  use digits <- party.do(party.digits())

  let value = result.unwrap(int.parse(digits), 0)

  let signed_value = case sign {
    Ok("-") -> -value
    _ -> value
  }

  party.return(signed_value)
}
