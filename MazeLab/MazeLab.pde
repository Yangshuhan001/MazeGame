// Processing Java mode. Arrows move the player. R resets the game.
// State: 0 playing, 1 escaped, 2 out of health, 3 caught.
int state;
Walker player;
int held, requested;
boolean tapped;
Monster[] enemies;

void setup() {
  size(540, 420);
  resetGame();
}

void resetGame() {
  state = 0;
  held = 0;
  requested = 0;
  tapped = false;
  player = new Walker(1, 1);
  enemies = new Monster[2];
  enemies[0] = new Monster(1, 5, 5, 5);
  enemies[1] = new Monster(7, 1, 7, 4);
}

void draw() {
  background(19, 28, 48);
  if (state == 0) {
    if (!player.moving) {
      if (requested == LEFT) player.step(-1, 0);
      if (requested == RIGHT) player.step(1, 0);
      if (requested == UP) player.step(0, -1);
      if (requested == DOWN) player.step(0, 1);
      // Stop repeating after a wall hit until the next key press.
      tapped = false;
      if (!player.moving || held == 0) requested = 0;
    }
    player.update();
    if (player.hp == 0) state = 2;
    if (PVector.dist(player.pos, goal) == 0) state = 1;
    for (int i = 0; i < enemies.length; i++) {
      enemies[i].update();
      // The two radii add up to 32 pixels.
      if (PVector.dist(player.pos, enemies[i].pos) <= 32) state = 3;
    }
  }
  drawBoard();
  drawGoal();
  for (int i = 0; i < enemies.length; i++) enemies[i].display();
  player.display();
  if (state != 0) drawResult();
}

void keyPressed() {
  if (key == 'r' || key == 'R') resetGame();
  if (state == 0 && key == CODED && held != keyCode) {
    held = keyCode;
    requested = keyCode;
    tapped = true;
  }
}

void keyReleased() {
  if (key == CODED && held == keyCode) {
    held = 0;
    if (!tapped) requested = 0;
  }
}
