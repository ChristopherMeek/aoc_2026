import gleam/dict
import gleam/int
import gleam/list
import gleam/option.{type Option, None, Some}
import gleam/result
import gleam/set
import yog/builder/labeled
import yog/model
import yog/pathfinding/unweighted

import common/types.{type DayResult, DayResult}
import day_06/parser

pub fn solve(input: String) -> DayResult {
  DayResult(int.to_string(part_1(input)), part_2(input))
}

pub fn part_1(input: String) -> Int {
  let graph =
    parser.parse(input)
    |> dict.fold(labeled.undirected(), fn(builder, node, connections) {
      set.fold(connections, builder, fn(builder, connection) {
        labeled.add_unweighted_edge(builder, node, connection)
      })
    })
    |> labeled.to_graph

  let central =
    model.all_nodes(graph)
    |> list.fold(None, fn(best: Option(#(Int, model.NodeId)), source) {
      let eccentricity =
        unweighted.single_source_distances(graph, source)
        |> dict.values
        |> list.fold(0, int.max)

      case best {
        None -> Some(#(eccentricity, source))
        Some(#(best_eccentricity, best_source)) ->
          case eccentricity < best_eccentricity {
            True -> Some(#(eccentricity, source))
            False -> Some(#(best_eccentricity, best_source))
          }
      }
    })

  case central {
    None -> 0
    Some(#(_eccentricity, node_id)) ->
      case model.node(graph, node_id) {
        Ok(name) -> int.parse(name) |> result.unwrap(0)
        Error(_) -> 0
      }
  }
}

type Symmetry {
  Identity
  Rotate90
  Rotate180
  Rotate270
  ReflectVertical
  ReflectHorizontal
  ReflectMain
  ReflectAnti
}

pub fn part_2(input: String) -> String {
  let builder =
    parser.parse(input)
    |> dict.fold(labeled.undirected(), fn(builder, node, connections) {
      set.fold(connections, builder, fn(builder, connection) {
        labeled.add_unweighted_edge(builder, node, connection)
      })
    })

  let graph = labeled.to_graph(builder)

  let assert Ok(id_1) = labeled.get_id(builder, "1")
  let assert Ok(id_2) = labeled.get_id(builder, "2")
  let assert Ok(id_3) = labeled.get_id(builder, "3")
  let assert Ok(id_2026) = labeled.get_id(builder, "2026")

  let corners =
    model.all_nodes(graph)
    |> list.filter(fn(node) { model.degree(graph, node) == 2 })

  let side = square_side(graph, corners)

  case orient_coordinate(graph, corners, side, id_1, id_2, id_3, id_2026) {
    None -> "unknown"
    Some(#(x, y)) -> "(" <> int.to_string(x) <> "," <> int.to_string(y) <> ")"
  }
}

fn square_side(graph: model.Graph(n, e), corners: List(model.NodeId)) -> Int {
  let diameter =
    list.fold(corners, 0, fn(maximum, corner) {
      let distances = unweighted.single_source_distances(graph, corner)

      list.fold(corners, maximum, fn(current, target) {
        let distance =
          dict.get(distances, target)
          |> result.unwrap(0)

        int.max(current, distance)
      })
    })

  { diameter / 2 } + 1
}

fn orient_coordinate(
  graph: model.Graph(n, e),
  corners: List(model.NodeId),
  side: Int,
  id_1: model.NodeId,
  id_2: model.NodeId,
  id_3: model.NodeId,
  id_2026: model.NodeId,
) -> Option(#(Int, Int)) {
  list.fold(corners, None, fn(found, corner_a) {
    case found {
      Some(_) -> found
      None -> {
        let distances_a = unweighted.single_source_distances(graph, corner_a)

        let adjacent =
          corners
          |> list.filter(fn(node) {
            node != corner_a
            && dict.get(distances_a, node)
            |> result.unwrap(-1)
            == side - 1
          })

        case adjacent {
          [edge_x, edge_y] ->
            try_axes(
              graph,
              corner_a,
              edge_x,
              edge_y,
              side,
              id_1,
              id_2,
              id_3,
              id_2026,
            )
          _ -> None
        }
      }
    }
  })
}

fn try_axes(
  graph: model.Graph(n, e),
  corner_a: model.NodeId,
  edge_x: model.NodeId,
  edge_y: model.NodeId,
  side: Int,
  id_1: model.NodeId,
  id_2: model.NodeId,
  id_3: model.NodeId,
  id_2026: model.NodeId,
) -> Option(#(Int, Int)) {
  try_axis_assignment(
    graph,
    corner_a,
    edge_x,
    edge_y,
    side,
    id_1,
    id_2,
    id_3,
    id_2026,
  )
  |> fn(result_one) {
    case result_one {
      Some(_) -> result_one
      None ->
        try_axis_assignment(
          graph,
          corner_a,
          edge_y,
          edge_x,
          side,
          id_1,
          id_2,
          id_3,
          id_2026,
        )
    }
  }
}

fn try_axis_assignment(
  graph: model.Graph(n, e),
  corner_a: model.NodeId,
  edge_x: model.NodeId,
  edge_y: model.NodeId,
  side: Int,
  id_1: model.NodeId,
  id_2: model.NodeId,
  id_3: model.NodeId,
  id_2026: model.NodeId,
) -> Option(#(Int, Int)) {
  let distances_a = unweighted.single_source_distances(graph, corner_a)
  let distances_x = unweighted.single_source_distances(graph, edge_x)
  let distances_y = unweighted.single_source_distances(graph, edge_y)

  let canonical_1 =
    coordinate_from_distances(distances_a, distances_x, distances_y, side, id_1)
  let canonical_2 =
    coordinate_from_distances(distances_a, distances_x, distances_y, side, id_2)
  let canonical_3 =
    coordinate_from_distances(distances_a, distances_x, distances_y, side, id_3)
  let canonical_2026 =
    coordinate_from_distances(
      distances_a,
      distances_x,
      distances_y,
      side,
      id_2026,
    )

  let symmetries = [
    Identity,
    Rotate90,
    Rotate180,
    Rotate270,
    ReflectVertical,
    ReflectHorizontal,
    ReflectMain,
    ReflectAnti,
  ]

  list.fold(symmetries, None, fn(found, symmetry) {
    case found {
      Some(_) -> found
      None -> {
        let #(base_x, base_y) = transform(symmetry, side, canonical_1)
        let tx = 47 - base_x
        let ty = 30 - base_y

        let #(x2, y2) = transform(symmetry, side, canonical_2)
        let #(x3, y3) = transform(symmetry, side, canonical_3)

        case
          #(x2 + tx, y2 + ty) == #(29, 59) && #(x3 + tx, y3 + ty) == #(56, 35)
        {
          False -> None
          True -> {
            let #(target_x, target_y) =
              transform(symmetry, side, canonical_2026)

            Some(#(target_x + tx, target_y + ty))
          }
        }
      }
    }
  })
}

fn coordinate_from_distances(
  distances_a: dict.Dict(model.NodeId, Int),
  distances_x: dict.Dict(model.NodeId, Int),
  distances_y: dict.Dict(model.NodeId, Int),
  side: Int,
  node: model.NodeId,
) -> #(Int, Int) {
  let distance_a = dict.get(distances_a, node) |> result.unwrap(0)
  let distance_x = dict.get(distances_x, node) |> result.unwrap(0)
  let distance_y = dict.get(distances_y, node) |> result.unwrap(0)

  #(
    { distance_a - distance_x + side - 1 } / 2,
    { distance_a - distance_y + side - 1 } / 2,
  )
}

fn transform(
  symmetry: Symmetry,
  side: Int,
  coordinate: #(Int, Int),
) -> #(Int, Int) {
  let #(x, y) = coordinate
  let maximum = side - 1

  case symmetry {
    Identity -> #(x, y)
    Rotate90 -> #(y, maximum - x)
    Rotate180 -> #(maximum - x, maximum - y)
    Rotate270 -> #(maximum - y, x)
    ReflectVertical -> #(maximum - x, y)
    ReflectHorizontal -> #(x, maximum - y)
    ReflectMain -> #(y, x)
    ReflectAnti -> #(maximum - y, maximum - x)
  }
}
