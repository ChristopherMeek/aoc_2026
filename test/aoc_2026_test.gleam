import aoc_2026
import gleeunit

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn day_1_test() {
  assert aoc_2026.run(["1"]) == Ok("Part 1: TODO\nPart 2: TODO")
}

pub fn missing_day_test() {
  assert aoc_2026.run([])
    == Error("Usage: gleam run -- <day> (available days: 1)")
}

pub fn unknown_day_test() {
  assert aoc_2026.run(["2"])
    == Error("Usage: gleam run -- <day> (available days: 1)")
}

pub fn invalid_day_test() {
  assert aoc_2026.run(["not-a-day"])
    == Error("Usage: gleam run -- <day> (available days: 1)")
}

pub fn extra_arguments_test() {
  assert aoc_2026.run(["1", "extra"])
    == Error("Usage: gleam run -- <day> (available days: 1)")
}
