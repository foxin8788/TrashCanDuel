class PaperBall {
  PVector position;
  PVector velocity = new PVector();
  PVector acceleration = new PVector();
  float RADIUS = 6;

  PaperBall(float x, float y) {
    position = new PVector(x, y);
  }
  void update() {
    velocity.add(acceleration);
    velocity.mult(0.99f);
  
    float speed = sqrt(velocity.x * velocity.x + velocity.y * velocity.y);
    if (speed > 8) {
      velocity.mult(8 / speed);
    }
  
    position.add(velocity);
    acceleration.x = 0;
    acceleration.y = 0;

    if (position.x < LEFT_WALL + RADIUS) {
      position.x = LEFT_WALL + RADIUS;
      velocity.x = abs(velocity.x);
    } else if (position.x > RIGHT_WALL - RADIUS) {
      position.x = RIGHT_WALL - RADIUS;
      velocity.x = -abs(velocity.x);
    }

    if (position.y < TOP_WALL + RADIUS) {
      position.y = TOP_WALL + RADIUS;
      velocity.y = abs(velocity.y);
    } else if (position.y > BOTTOM_WALL - RADIUS) {
      position.y = BOTTOM_WALL - RADIUS;
      velocity.y = -abs(velocity.y);
    }
  }
  void display() {
    float x = position.x;
    float y = position.y;

    stroke(92, 86, 77);
    strokeWeight(1);
    fill(255);
    ellipse(x, y, 12, 12);
    line(x - 3, y - 1, x - 1, y + 2);
    line(x - 1, y + 2, x + 3, y);
  }
}
