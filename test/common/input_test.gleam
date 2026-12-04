import common/input
import gleam/result

pub fn read_input_trims_whitespace_test() {
  assert input.read("test/common/input_fixture.txt") == Ok("trimmed input")
}

pub fn read_input_test() {
  assert result.is_ok(input.read("src/day_01/input.txt"))
}

pub fn missing_input_test() {
  assert input.read("src/day_00/input.txt")
    == Error("Could not read input file: src/day_00/input.txt")
}
