pub type Instruction {
  Location(x: Int, y: Int)
  Move(x: Int, y: Int, from: String)
  Between(left: String, right: String)
}
