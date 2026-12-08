import common/types.{type DayResult, DayResult}
import gleam/dict
import gleam/int
import gleam/list
import gleam/string

pub fn solve(_input: String) -> DayResult {
  DayResult(part_1(), part_2())
}

fn part_1() {
  find_password("gwcsktvn", 1573, 16)
}

fn part_2() {
  find_password("gwcsktvn", 1573 + 100_000_000_000_000, 16)
}

fn find_password(seed: String, password_start: Int, password_length: Int) {
  let seed_chars =
    string.split(seed, "")
    |> list.index_fold(dict.new(), fn(acc, c, i) { dict.insert(acc, i + 1, c) })

  let seed_length = dict.size(seed_chars)

  int.range(
    password_start,
    password_start + password_length,
    "",
    fn(password, position) {
      let assert Ok(char) =
        dict.get(seed_chars, seed_position(position, seed_length))
      password <> char
    },
  )
}

pub fn seed_position(position: Int, seed_length: Int) -> Int {
  case position <= seed_length {
    True -> position
    False ->
      seed_position(source_position(position - seed_length, 1), seed_length)
  }
}

fn source_position(offset: Int, block_size: Int) -> Int {
  case offset <= block_size {
    True -> 2 * block_size - offset
    False -> source_position(offset - block_size, block_size + 1)
  }
}
