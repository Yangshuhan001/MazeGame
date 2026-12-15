// One row contains nine cells. 1 is a wall and 0 is a path.
int[] tiles = {
  1,1,1,1,1,1,1,1,1,
  1,0,0,0,1,0,0,0,1,
  1,1,1,0,1,0,1,0,1,
  1,0,0,0,1,0,0,0,1,
  1,0,0,1,0,0,1,0,1,
  1,0,0,0,0,0,1,0,1,
  1,1,1,1,1,1,1,1,1
};

boolean wall(int x, int y) {
  if (x < 0 || x >= 9 || y < 0 || y >= 7) return true;
  return tiles[y * 9 + x] == 1;
}

void drawBoard() {
  noStroke();
  for (int y = 0; y < 7; y++) {
    for (int x = 0; x < 9; x++) {
      int a = x * 60;
      int b = y * 60;
      if (wall(x, y)) {
        fill(36, 54, 93);
        rect(a+2, b+2, 56, 56);
        fill(63, 88, 139);
        rect(a+2, b+2, 56, 50);
        fill(90, 121, 174);
        rect(a+8, b+5, 44, 3);
      } else {
        fill(60, 80, 114);
        ellipse(a+30, b+30, 5, 5);
      }
    }
  }
}
