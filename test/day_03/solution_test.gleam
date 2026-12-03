import day_03/solution.{part_1, part_2}

pub fn part_1_example_1_test() {
  assert part_1(
      "#...#
.....
.....
.....
#...#",
    )
    == 1
}

pub fn part_1_example_2_test() {
  assert part_1(
      ".#..#
.....
.....
.#..#
.....",
    )
    == 1
}

pub fn part_1_example_3_test() {
  assert part_1(
      ".....
.....
.##..
.##..
.....",
    )
    == 1
}

pub fn part_1_example_4_test() {
  assert part_1(
      "#.###
.##.#
##.##
.#.#.
.##.#",
    )
    == 1
}

pub fn part_1_example_5_test() {
  assert part_1(
      "#..#
.##.
.##.
#..#",
    )
    == 2
}

pub fn part_1_example_6_test() {
  assert part_1(
      "#...#
.....
..#.#
.....
#.#.#",
    )
    == 2
}

pub fn part_1_example_7_test() {
  assert part_1(
      "#...#..
.......
..#...#
.......
#...#..
.......
..#...#",
    )
    == 2
}

pub fn part_1_example_8_test() {
  assert part_1(
      ".##..
.##.#
.....
#.##.
..##.",
    )
    == 2
}

pub fn part_1_example_9_test() {
  assert part_1(
      "#.#.#
.....
#.#.#
.....
#.#.#",
    )
    == 5
}

pub fn part_1_example_10_test() {
  assert part_1(
      "#####
#####
#####
#####
#####",
    )
    == 30
}

pub fn part_2_example_1_test() {
  assert part_2(
      "#...#
.....
.....
.....
#...#",
    )
    == 1
}

pub fn part_2_example_2_test() {
  assert part_2(
      ".#...
....#
.....
#....
...#.",
    )
    == 1
}

pub fn part_2_example_3_test() {
  assert part_2(
      "..#..
.....
#...#
.....
..#..",
    )
    == 1
}

pub fn part_2_example_4_test() {
  assert part_2(
      "....#..
.......
#......
.......
......#
.......
..#....",
    )
    == 1
}

pub fn part_2_example_5_test() {
  assert part_2(
      "#..#..#
.......
.......
#..#..#
.......
.......
#..#..#",
    )
    == 6
}

pub fn part_2_example_6_test() {
  assert part_2(
      "..#....
....#..
.#....#
...#...
#....#.
..#....
....#..",
    )
    == 6
}

pub fn part_2_example_7_test() {
  assert part_2(
      "#.###
.##.#
##.##
.#.#.
.##.#",
    )
    == 5
}

pub fn part_2_example_8_test() {
  assert part_2(
      "#######
#######
#######
#######
#######
#######
#######",
    )
    == 196
}
