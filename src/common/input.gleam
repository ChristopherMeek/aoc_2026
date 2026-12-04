import gleam/int
import gleam/list
import gleam/result
import gleam/string
import simplifile

pub fn read(path: String) -> Result(String, String) {
  simplifile.read(path)
  |> result.map(string.trim)
  |> result.map_error(fn(_) { "Could not read input file: " <> path })
}

pub fn lines(input: String) -> List(String) {
  input
  |> string.split("\n")
  |> list.map(string.trim)
}

pub fn to_ints(list: List(String)) -> List(Int) {
  list
  |> list.map(fn(line) {
    let assert Ok(value) = int.parse(line)
    value
  })
}
