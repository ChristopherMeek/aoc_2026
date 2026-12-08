import common/types.{type DayResult, DayResult} as _
import day_05/parser
import gleam/deque.{type Deque}
import gleam/int
import gleam/list
import gleam/option.{None, Some}
import gleam/result
import gleam/set.{type Set}
import gleam/string

import day_05/types.{
  type Instruction, Append, Backspace, Divide, Instruction, Multiply, Octal,
  Replace,
}

pub fn solve(input: String) -> DayResult {
  DayResult(int.to_string(part_1(input)), int.to_string(part_2(input)))
}

pub fn part_1(input: String) -> Int {
  let assert Ok(instructions) = parser.parse(input)

  [0, 1, 2, 3]
  |> list.flat_map(sequences(instructions, _))
  |> list.map(fn(sequence) { run(list.reverse(sequence), 0) })
  |> set.from_list
  |> set.to_list
  |> int.sum
}

pub fn part_2(input: String) -> Int {
  let assert Ok(instructions) = parser.parse(input)

  let seen = set.from_list([0])
  let queue = deque.from_list([0])

  search(instructions, seen, queue)
}

pub fn search(
  instructions: List(Instruction),
  seen: Set(Int),
  queue: Deque(Int),
) -> Int {
  case deque.pop_front(queue) {
    Error(_) -> seen |> set.to_list |> int.sum
    Ok(#(current, queue)) -> {
      let next =
        instructions
        |> list.map(fn(instruction) { run([instruction], current) })
        |> list.filter(fn(value) { !set.contains(seen, value) })
        |> list.filter(fn(value) { value < 10_000 })

      let seen = set.union(seen, set.from_list(next))
      let queue =
        list.fold(next, queue, fn(queue, value) {
          deque.push_back(queue, value)
        })

      search(instructions, seen, queue)
    }
  }
}

// Every ordered sequence of the given length, buttons may repeat.
// Sequences are built reversed, so callers must reverse before running.
fn sequences(
  buttons: List(Instruction),
  length: Int,
) -> List(List(Instruction)) {
  case length {
    0 -> [[]]
    _ ->
      sequences(buttons, length - 1)
      |> list.flat_map(fn(sequence) {
        list.map(buttons, fn(button) { [button, ..sequence] })
      })
  }
}

pub fn run(programme: List(Instruction), start: Int) -> Int {
  programme
  |> list.fold(start, fn(acc, instruction) {
    case instruction {
      Instruction(Append, Some(value), _) ->
        { int.to_string(acc) <> int.to_string(value) }
        |> int.parse
        |> result.unwrap(0)
      Instruction(Multiply, Some(value), _) -> acc * value
      Instruction(Divide, Some(value), _) -> acc / value
      Instruction(Replace, Some(old), Some(new)) ->
        int.to_string(acc)
        |> string.replace(int.to_string(old), int.to_string(new))
        |> int.parse
        |> result.unwrap(0)
      Instruction(Octal, None, None) ->
        int.to_base8(acc) |> int.parse |> result.unwrap(0)
      Instruction(Backspace, None, None) -> acc / 10
      _ -> acc
    }
  })
}
