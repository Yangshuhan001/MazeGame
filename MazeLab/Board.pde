// Each character is one tile. A dot is an open path.
String[] rows = {
  "#########",
  "#...#...#",
  "###.#.#.#",
  "#...#.#.#",
  "#.###.#.#",
  "#.....#.#",
  "#########"
};
int tile = 60;

void drawBoard() {
  for (int y = 0; y < rows.length; y++) {
    for (int x = 0; x < rows[y].length(); x++) {
      if (rows[y].charAt(x) == '#') {
        fill(56, 82, 119);
      } else {
        fill(29, 42, 66);
      }
      rect(x * tile + 2, y * tile + 2, tile - 4, tile - 4, 9);
    }
  }
}
