PVector goal = new PVector(450, 330);

void drawGoal() {
  noFill();
  strokeWeight(4);
  stroke(100, 246, 208);
  ellipse(goal.x, goal.y, 42, 42);
  noStroke();
  fill(100, 246, 208);
  ellipse(goal.x, goal.y, 12, 12);
  if (state == 1) {
    noFill();
    stroke(100, 246, 208);
    rect(4, 4, 532, 412);
    noStroke();
  }
}
