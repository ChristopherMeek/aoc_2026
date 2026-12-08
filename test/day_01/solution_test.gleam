import common/types.{DayResult}
import day_01/solution

pub fn solve_test() {
  assert solution.solve(
      "57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76",
    )
    == DayResult(part_one: "186276", part_two: "193050")
}
