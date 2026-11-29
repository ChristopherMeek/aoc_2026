import gleam/result
import simplifile

pub fn read(path: String) -> Result(String, String) {
  simplifile.read(path)
  |> result.map_error(fn(_) { "Could not read input file: " <> path })
}
