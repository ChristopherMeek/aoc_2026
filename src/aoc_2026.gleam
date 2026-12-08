import argv
import common/input
import common/types.{DayResult}
import day_01/solution as day_01
import day_02/solution as day_02
import day_03/solution as day_03
import day_04/solution as day_04
import day_05/solution as day_05
import day_06/solution as day_06
import day_07/solution as day_07
import day_08/solution as day_08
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
      let DayResult(part_one:, part_two:) = day_01.solve(text)
      Ok("Part 1: " <> part_one <> "\nPart 2: " <> part_two)
    }
    ["2"] -> {
      use text <- result.try(input.read("src/day_02/input.txt"))
      let #(part_1, part_2) = day_02.solve(text)
      Ok("Part 1: " <> part_1 <> "\nPart 2: " <> part_2)
    }
    ["3"] -> {
      use text <- result.try(input.read("src/day_03/input.txt"))
      let DayResult(part_one:, part_two:) = day_03.solve(text)
      Ok("Part 1: " <> part_one <> "\nPart 2: " <> part_two)
    }
    ["4"] -> {
      use text <- result.try(input.read("src/day_04/input.txt"))
      let DayResult(part_one:, part_two:) = day_04.solve(text)
      Ok("Part 1: " <> part_one <> "\nPart 2: " <> part_two)
    }
    ["5"] -> {
      use text <- result.try(input.read("src/day_05/input.txt"))
      let DayResult(part_one:, part_two:) = day_05.solve(text)
      Ok("Part 1: " <> part_one <> "\nPart 2: " <> part_two)
    }
    ["6"] -> {
      use text <- result.try(input.read("src/day_06/input.txt"))
      let DayResult(part_one:, part_two:) = day_06.solve(text)
      Ok("Part 1: " <> part_one <> "\nPart 2: " <> part_two)
    }
    ["7"] -> {
      use text <- result.try(input.read("src/day_07/input.txt"))
      let DayResult(part_one:, part_two:) = day_07.solve(text)
      Ok("Part 1: " <> part_one <> "\nPart 2: " <> part_two)
    }
    ["8"] -> {
      use text <- result.try(input.read("src/day_08/input.txt"))
      let DayResult(part_one:, part_two:) = day_08.solve(text)
      Ok("Part 1: " <> part_one <> "\nPart 2: " <> part_two)
    }
    _ ->
      Error(
        "Usage: gleam run -- <day> (available days: 1, 2, 3, 4, 5, 6, 7, 8)",
      )
  }
}
