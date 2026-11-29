import common/input

pub fn read_input_test() {
  assert Ok(_) = input.read("src/day_01/input.txt")
}

pub fn missing_input_test() {
  assert input.read("src/day_00/input.txt") ==
    Error("Could not read input file: src/day_00/input.txt")
}
