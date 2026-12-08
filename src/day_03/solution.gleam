import common/types.{type DayResult, DayResult}
import gleam/int
import gleam/list
import gleam/set
import gleam/string

pub fn solve(input: String) -> DayResult {
  DayResult(int.to_string(part_1(input)), int.to_string(part_2(input)))
}

pub fn part_1(input: String) -> Int {
  let hashes = input |> hash_locations

  hashes
  |> square_candidates
  |> actual_squares(hashes)
  |> list.length
}

pub fn part_2(input: String) -> Int {
  let hashes = input |> hash_locations

  hashes
  |> rotated_square_candidates
  |> actual_squares(hashes)
  |> list.length
}

pub fn hash_locations(input: String) -> List(#(Int, Int)) {
  input
  |> string.trim
  |> string.split("\n")
  |> list.index_map(fn(line, line_index) {
    line
    |> string.to_graphemes
    |> list.index_map(fn(char, char_index) {
      case char {
        "#" -> [#(line_index, char_index)]
        _ -> []
      }
    })
  })
  |> list.flatten
  |> list.flatten
}

/// Takes in the list of all hashes in the input string and generates a list of candidate coordinates for squares
/// each starting hash is then expanded to the other four corners of the candiudate square with sizes from 1 to 150
pub fn square_candidates(
  top_lefts: List(#(Int, Int)),
) -> List(set.Set(#(Int, Int))) {
  top_lefts
  |> list.flat_map(fn(top_left) {
    let #(x, y) = top_left
    int.range(from: 1, to: 151, with: [], run: fn(sizes, size) {
      list.prepend(sizes, size)
    })
    |> list.reverse
    |> list.map(fn(size) {
      set.from_list([
        #(x, y),
        #(x + size, y),
        #(x, y + size),
        #(x + size, y + size),
      ])
    })
  })
}

pub fn rotated_square_candidates(
  hashes: List(#(Int, Int)),
) -> List(set.Set(#(Int, Int))) {
  hashes
  |> list.combination_pairs
  |> list.flat_map(fn(pair) {
    let #(a, b) = pair
    let #(x1, y1) = a
    let #(x2, y2) = b

    let dx = x2 - x1
    let dy = y2 - y1

    [
      set.from_list([a, b, #(x1 - dy, y1 + dx), #(x2 - dy, y2 + dx)]),
      set.from_list([a, b, #(x1 + dy, y1 - dx), #(x2 + dy, y2 - dx)]),
    ]
  })
  |> set.from_list
  |> set.to_list
}

/// Takes in the list of candidate squares and filters out any that do not have all four corners as hashes in the input string
pub fn actual_squares(
  candidates: List(set.Set(#(Int, Int))),
  hashes: List(#(Int, Int)),
) -> List(set.Set(#(Int, Int))) {
  candidates
  |> list.filter(fn(candidate) {
    case set.to_list(candidate) {
      [a, b, c, d] ->
        list.contains(hashes, a)
        && list.contains(hashes, b)
        && list.contains(hashes, c)
        && list.contains(hashes, d)
      _ -> False
    }
  })
}
