// The entire result card is a restart button.
void drawResult() {
  fill(18, 28, 51);
  rect(0, 0, 540, 420);
  if (state == 1) fill(106, 242, 204);
  else fill(255, 111, 145);
  ellipse(270, 159, 112, 112);
  fill(20, 31, 57);
  ellipse(250, 145, 12, 16);
  ellipse(290, 145, 12, 16);
  ellipse(270, 177, 46, 29);
  if (state == 1) {
    fill(106, 242, 204);
    rect(245, 160, 50, 16);
  } else {
    fill(255, 111, 145);
    rect(245, 177, 50, 16);
  }
  fill(255);
  if (state == 1) text("YOU WIN", 243, 246);
  else text("GAME OVER", 234, 246);
  // A return arrow marks the reset action.
  fill(109, 237, 211);
  rect(220, 270, 100, 49);
  fill(24, 39, 62);
  rect(250, 285, 43, 5);
  rect(288, 285, 5, 18);
  rect(258, 298, 35, 5);
  for (int i = 0; i < 8; i++) rect(246+i, 287-i, 1, 1+2*i);
}

void mousePressed() {
  if (state != 0) resetGame();
}
