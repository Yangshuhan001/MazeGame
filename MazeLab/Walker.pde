class Walker {
  int col, row, hp, flash;
  PVector pos, velocity, acceleration, target;
  boolean moving;

  Walker(int x, int y) {
    col = x;
    row = y;
    hp = 3;
    pos = new PVector(x*60+30, y*60+30);
    target = new PVector(pos.x, pos.y);
    velocity = new PVector(0, 0);
    acceleration = new PVector(0, 0);
  }

  void step(int dx, int dy) {
    if (moving) return;
    if (wall(col+dx, row+dy)) {
      hp--;
      flash = 15;
      return;
    }
    col += dx;
    row += dy;
    target = new PVector(col*60+30, row*60+30);
    acceleration = new PVector(dx, dy);
    moving = true;
  }

  void update() {
    if (flash > 0) flash--;
    if (moving) {
      // Accelerate to five pixels per frame, then keep that speed.
      if (velocity.mag() < 5) velocity.add(acceleration);
      if (PVector.dist(pos, target) <= velocity.mag()) {
        pos.x = target.x;
        pos.y = target.y;
        velocity.mult(0);
        acceleration.mult(0);
        moving = false;
      } else {
        pos.add(velocity);
      }
    }
  }

  void display() {
    if (flash > 0) fill(255, 85, 110);
    else fill(255, 203, 87);
    ellipse(pos.x, pos.y, 30, 30);
    fill(52, 38, 50);
    ellipse(pos.x-5, pos.y-2, 4, 6);
    ellipse(pos.x+5, pos.y-2, 4, 6);
    // The three segments show the remaining health.
    for (int i = 0; i < 3; i++) {
      if (i < hp) fill(255, 110, 145);
      else fill(36, 46, 72);
      rect(16+i*44, 21, 39, 15);
    }
  }
}
