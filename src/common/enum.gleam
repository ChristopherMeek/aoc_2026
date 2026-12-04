import gleam/dict
import gleam/list

pub type Frequency(value) {
  Frequency(value: value, frequency: Int)
}

pub fn frequencies(items: List(value)) -> dict.Dict(value, Int) {
  list.fold(items, dict.new(), fn(counts, item) {
    case dict.get(counts, item) {
      Ok(count) -> dict.insert(counts, item, count + 1)
      Error(_) -> dict.insert(counts, item, 1)
    }
  })
}

pub fn to_frequencies(
  frequencies: dict.Dict(value, Int),
) -> List(Frequency(value)) {
  frequencies
  |> dict.to_list
  |> list.map(fn(pair) {
    let #(value, frequency) = pair
    Frequency(value: value, frequency: frequency)
  })
}
