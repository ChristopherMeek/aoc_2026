import day_07/solution

pub fn bareiss_simple_midpoint_test() {
  let input =
    "A is at 1,2\nB is 3,4 from A\nC is between A and B\nX is between A and C"
  let result = solution.part_2(input)
  assert result == #(1, 3)
}
