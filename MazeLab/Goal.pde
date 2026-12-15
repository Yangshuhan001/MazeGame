// The ring lights up when the two grid positions match.
PVector goal = new PVector(7, 5);

void drawGoal() {
  noFill();
  strokeWeight(4);
  stroke(95, 231, 198);
  ellipse(goal.x * tile + 30, goal.y * tile + 30, 44, 44);
  if (PVector.dist(cell, goal) == 0) {
    rect(6, 6, width - 12, height - 12, 14);
  }
  noStroke();
}
