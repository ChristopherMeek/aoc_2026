import day_07/parser
import day_07/types
import gleam/dict

pub fn location_parser_test() {
  let input = "A is at 1,2"
  let expected = dict.from_list([#("A", types.Location(x: 1, y: 2))])
  let result = parser.parse(input)
  assert result == expected
}

pub fn move_parser_test() {
  let input = "B is 3,4 from A"
  let expected = dict.from_list([#("B", types.Move(x: 3, y: 4, from: "A"))])
  let result = parser.parse(input)
  assert result == expected
}

pub fn between_parser_test() {
  let input = "C is between A and B"
  let expected = dict.from_list([#("C", types.Between(left: "A", right: "B"))])
  let result = parser.parse(input)
  assert result == expected
}

pub fn multiple_instructions_test() {
  let input = "A is at 1,2\nB is 3,4 from A\nC is between A and B"
  let expected =
    dict.from_list([
      #("A", types.Location(x: 1, y: 2)),
      #("B", types.Move(x: 3, y: 4, from: "A")),
      #("C", types.Between(left: "A", right: "B")),
    ])
  let result = parser.parse(input)
  assert result == expected
}
