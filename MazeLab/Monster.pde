class Monster {
  PVector pos, velocity;
  int leftEdge, rightEdge, topEdge, bottomEdge;

  Monster(int x1, int y1, int x2, int y2) {
    leftEdge = x1*60+30;
    rightEdge = x2*60+30;
    topEdge = y1*60+30;
    bottomEdge = y2*60+30;
    pos = new PVector(leftEdge, topEdge);
    if (x1 == x2) velocity = new PVector(0, 1);
    else velocity = new PVector(1, 0);
  }

  void update() {
    pos.add(velocity);
    // Both patrols move one pixel per frame along an open corridor.
    if (pos.x == leftEdge && velocity.x < 0) velocity.x = 1;
    if (pos.x == rightEdge && velocity.x > 0) velocity.x = -1;
    if (pos.y == topEdge && velocity.y < 0) velocity.y = 1;
    if (pos.y == bottomEdge && velocity.y > 0) velocity.y = -1;
  }

  void display() {
    float x = pos.x;
    float y = pos.y;
    fill(255, 98, 137);
    ellipse(x, y, 34, 34);
    for (int i = -1; i <= 1; i++) ellipse(x+i*10, y+12, 12, 12);
    for (int side = -1; side <= 1; side += 2) {
      fill(255);
      ellipse(x+side*7, y-3, 12, 12);
      fill(42, 24, 56);
      ellipse(x+side*7+velocity.x*2, y-3+velocity.y*2, 6, 6);
    }
  }
}
