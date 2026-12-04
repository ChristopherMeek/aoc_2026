import gleam/dict
import gleam/list

pub fn frequencies(items: List(value)) -> dict.Dict(value, Int) {
  list.fold(items, dict.new(), fn(counts, item) {
    case dict.get(counts, item) {
      Ok(count) -> dict.insert(counts, item, count + 1)
      Error(_) -> dict.insert(counts, item, 1)
    }
  })
}
