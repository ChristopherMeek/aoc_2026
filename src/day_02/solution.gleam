import gleam/int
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

type Journey {
  Journey(position: Waypoint, distance: Int)
}

pub fn solve(input: String) -> #(String, String) {
  #(int.to_string(part_1(input)), int.to_string(part_2(input)))
}

pub fn part_1(input: String) -> Int {
  let journey =
    input
    |> parse_waypoints
    |> list.fold(Journey(Red, 0), follow_waypoint)

  journey.distance
}

pub fn part_2(input: String) -> Int {
  let journey =
    input
    |> parse_waypoints
    |> take_largest_steps(Journey(Red, 0))

  journey.distance
}

fn parse_waypoints(input: String) -> List(Waypoint) {
  input
  |> string.trim
  |> string.to_graphemes
  |> list.map(parse_waypoint)
}

fn parse_waypoint(letter: String) -> Waypoint {
  case letter {
    "r" -> Red
    "o" -> Orange
    "y" -> Yellow
    "g" -> Green
    "b" -> Blue
    "v" -> Violet
    _ -> panic as "Unknown waypoint letter"
  }
}

fn follow_waypoint(journey: Journey, waypoint: Waypoint) -> Journey {
  let step = distance_between(journey.position, waypoint)

  Journey(waypoint, journey.distance + step)
}

fn take_largest_steps(available: List(Waypoint), journey: Journey) -> Journey {
  case available {
    [] -> journey
    _ -> {
      let #(waypoint, step) = choose_largest_step(journey.position, available)
      let remaining = remove_first(available, waypoint)

      take_largest_steps(remaining, Journey(waypoint, journey.distance + step))
    }
  }
}

fn choose_largest_step(
  position: Waypoint,
  available: List(Waypoint),
) -> #(Waypoint, Int) {
  list.fold(available, #(position, -1), fn(largest, candidate) {
    let candidate_step = distance_between(position, candidate)
    let #(_largest_waypoint, largest_step) = largest

    case candidate_step > largest_step {
      True -> #(candidate, candidate_step)
      False -> largest
    }
  })
}

fn remove_first(
  available: List(Waypoint),
  waypoint: Waypoint,
) -> List(Waypoint) {
  case available {
    [] -> []
    [head, ..tail] if head == waypoint -> tail
    [head, ..tail] -> [head, ..remove_first(tail, waypoint)]
  }
}

fn distance_between(start: Waypoint, finish: Waypoint) -> Int {
  let difference = waypoint_index(finish) - waypoint_index(start)

  case difference <= 0 {
    True -> difference + 6
    False -> difference
  }
}

fn waypoint_index(waypoint: Waypoint) -> Int {
  case waypoint {
    Red -> 0
    Orange -> 1
    Yellow -> 2
    Green -> 3
    Blue -> 4
    Violet -> 5
  }
}
