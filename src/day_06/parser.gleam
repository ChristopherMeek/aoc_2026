import common/input
import gleam/dict
import gleam/list
import gleam/set.{type Set}
import gleam/string

pub opaque type Parsed {
  Parsed(node: String, connections: Set(String))
}

pub fn parse(input: String) {
  input
  |> input.lines
  |> list.map(fn(line) {
    let parts =
      line
      |> string.split("-")
      |> list.map(string.trim)
    let assert [node, connections] = parts

    let connections =
      connections
      |> string.split(",")
      |> list.map(string.trim)
      |> set.from_list

    Parsed(node, connections)
  })
  |> to_adjacency_dict
}

fn to_adjacency_dict(parsed: List(Parsed)) -> dict.Dict(String, Set(String)) {
  list.fold(parsed, dict.new(), fn(adjacency, item) {
    let Parsed(node, connections) = item

    let adjacency = add_connections(adjacency, node, connections)

    list.fold(set.to_list(connections), adjacency, fn(adjacency, connection) {
      add_connections(adjacency, connection, set.from_list([node]))
    })
  })
}

fn add_connections(
  adjacency: dict.Dict(String, Set(String)),
  node: String,
  connections: Set(String),
) -> dict.Dict(String, Set(String)) {
  let existing = case dict.get(adjacency, node) {
    Ok(neighbours) -> neighbours
    Error(_) -> set.new()
  }

  dict.insert(adjacency, node, set.union(existing, connections))
}
