// Store grid coordinates. Convert to pixels only when drawing.
PVector cell = new PVector(1, 1);

void drawWalker() {
  fill(255, 193, 85);
  ellipse(cell.x * tile + 30, cell.y * tile + 30, 32, 32);
}

void keyPressed() {
  if (key == 'r' || key == 'R') {
    cell.set(1, 1);
    return;
  }
  if (key != CODED) return;
  int x = (int) cell.x;
  int y = (int) cell.y;
  if (keyCode == LEFT) x--;
  if (keyCode == RIGHT) x++;
  if (keyCode == UP) y--;
  if (keyCode == DOWN) y++;
  // The closed border keeps every candidate inside the array.
  if (rows[y].charAt(x) == '.') cell.set(x, y);
}
