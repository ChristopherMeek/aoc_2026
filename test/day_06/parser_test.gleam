import gleam/dict
import gleam/set

import day_06/parser.{parse}

pub fn parse_bidirectional_graph_test() {
  let input = "7-8
6-9,8
1-4,6
5-7,6,2
9-2,4
3-1
8-3"

  assert parse(input)
    == dict.from_list([
      #("7", set.from_list(["8", "5"])),
      #("8", set.from_list(["7", "6", "3"])),
      #("6", set.from_list(["9", "8", "1", "5"])),
      #("9", set.from_list(["6", "2", "4"])),
      #("1", set.from_list(["4", "6", "3"])),
      #("4", set.from_list(["1", "9"])),
      #("5", set.from_list(["7", "6", "2"])),
      #("2", set.from_list(["5", "9"])),
      #("3", set.from_list(["1", "8"])),
    ])
}
