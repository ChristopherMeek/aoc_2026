import gleam/list
import gleam/string

type Waypoint {
  Red
  Orange
  Yellow
  Green
  Blue
  Violet
}

pub fn solve(input: String) -> #(Int, Int) {
  #(part_1(input), part_2(input))
}

pub fn part_1(input: String) -> Int {
  let #(_position, distance) =
    input
    |> string.trim
    |> string.to_graphemes
    |> list.fold(#("r", 0), fn(state, waypoint) {
      let #(position, total) = state
      let step = distance_between(position, waypoint)
      #(waypoint, total + step)
    })

  distance
}

pub fn part_2(input: String) -> Int {
  let available = input |> string.trim |> string.to_graphemes
  take_largest_steps("r", 0, available)
}

fn take_largest_steps(
  position: String,
  total: Int,
  available: List(String),
) -> Int {
  case available {
    [] -> total
    _ -> {
      let #(waypoint, step) =
        list.fold(available, #(position, -1), fn(largest, candidate) {
          let candidate_step = distance_between(position, candidate)
          let #(_largest_waypoint, largest_step) = largest

          case candidate_step > largest_step {
            True -> #(candidate, candidate_step)
            False -> largest
          }
        })

      let remaining = remove_first(available, waypoint)
      take_largest_steps(waypoint, total + step, remaining)
    }
  }
}

fn remove_first(available: List(String), waypoint: String) -> List(String) {
  case available {
    [] -> []
    [head, ..tail] if head == waypoint -> tail
    [head, ..tail] -> [head, ..remove_first(tail, waypoint)]
  }
}

fn distance_between(start: String, finish: String) -> Int {
  let difference = waypoint_index(finish) - waypoint_index(start)

  case difference <= 0 {
    True -> difference + 6
    False -> difference
  }
}

fn waypoint_index(waypoint: String) -> Int {
  case waypoint {
    "r" -> 0
    "o" -> 1
    "y" -> 2
    "g" -> 3
    "b" -> 4
    "v" -> 5
    _ -> 0
  }
}
