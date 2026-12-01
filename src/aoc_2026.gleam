import argv
import common/input
import day_01/solution as day_01
import gleam/int
import gleam/io
import gleam/result

pub fn main() -> Nil {
  case run(argv.load().arguments) {
    Ok(answer) -> io.println(answer)
    Error(message) -> io.println("Error: " <> message)
  }
}

pub fn run(arguments: List(String)) -> Result(String, String) {
  case arguments {
    ["1"] -> {
      use text <- result.try(input.read("src/day_01/input.txt"))
      let #(part_1, part_2) = day_01.solve(text)
      Ok(
        "Part 1: "
        <> int.to_string(part_1)
        <> "\nPart 2: "
        <> int.to_string(part_2),
      )
    }
    _ -> Error("Usage: gleam run -- <day> (available days: 1)")
  }
}
