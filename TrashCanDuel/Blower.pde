class Blower {
  PVector position;
  int facing;
  color bodyColor;
  float moveSpeed = 4;
  boolean upHeld, downHeld;

  Blower(float x, float y, int direction, color teamColor) {
    position = new PVector(x, y);
    facing = direction;
    bodyColor = teamColor;
  }

  void update() {
    if (upHeld) {
      position.y -= moveSpeed;
    }
    if (downHeld) {
      position.y += moveSpeed;
    }

    // Keep the whole 40-pixel-tall blower inside the court.
    position.y = constrain(position.y, 120, 360);
  }

  void display() {
    float x = position.x;
    float y = position.y;

    stroke(60, 55, 50);
    strokeWeight(2);
    fill(bodyColor);
    ellipse(x, y, 30, 40);

    // Use the facing direction to place the eye and mouth.
    fill(255);
    ellipse(x + 5 * facing, y - 8, 9, 11);
    fill(60, 55, 50);
    ellipse(x + 7 * facing, y - 8, 3, 4);
    ellipse(x + 12 * facing, y + 5, 8, 6);
  }
}
