import day_02/solution

pub fn part_1_example_1_test() {
  assert solution.part_1("obbvb") == 16
}

pub fn part_1_example_2_test() {
  assert solution.part_1("roygbv") == 11
}

pub fn part_1_example_3_test() {
  assert solution.part_1("vbgyor") == 30
}

pub fn part_1_example_4_test() {
  assert solution.part_1("vvvvvv") == 35
}

pub fn part_2_example_1_test() {
  assert solution.part_2("rybryb") == 32
}

pub fn part_2_example_2_test() {
  assert solution.part_2("vrvbvg") == 33
}

pub fn part_2_example_3_test() {
  assert solution.part_2("groovyyoyo") == 55
}

pub fn part_2_example_4_test() {
  assert solution.part_2("roygbvroygbvroygbv") == 103
}
