// Add Board, then Walker, then Goal. Each tab adds one new feature.
void setup() {
  size(540, 420);
  noStroke();
}

void draw() {
  background(19, 28, 48);
  drawBoard();
  drawWalker();
  drawGoal();
}
