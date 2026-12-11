class PaperBall {
  PVector position;
  PVector velocity = new PVector();
  PVector acceleration = new PVector();
  float RADIUS = 6;
  float startX, startY;


  PaperBall(float x, float y) {
    position = new PVector(x, y);
    startX = x;
    startY = y;
  }
  
  int update() {
    float oldX = position.x;
    float oldY = position.y;
    
    velocity.add(acceleration);
    velocity.mult(0.99f);
  
    float speed = sqrt(velocity.x * velocity.x + velocity.y * velocity.y);
    if (speed > 8) {
      velocity.mult(8 / speed);
    }
  
    position.add(velocity);
    acceleration.x = 0;
    acceleration.y = 0;

    if (position.y < TOP_WALL + RADIUS) {
      position.y = TOP_WALL + RADIUS;
      velocity.y = abs(velocity.y);
    } else if (position.y > BOTTOM_WALL - RADIUS) {
      position.y = BOTTOM_WALL - RADIUS;
      velocity.y = -abs(velocity.y);
    }
    
    if (position.x < LEFT_WALL + RADIUS) {
      return checkSide(oldX, oldY, LEFT_WALL, -1);
    } else if (position.x > RIGHT_WALL - RADIUS) {
      return checkSide(oldX, oldY, RIGHT_WALL, 1);
    }
    return 0;
    
  }
    
    int checkSide(float oldX, float oldY, float wallX, int side) {
    boolean crossed = side * (oldX - wallX) < 0
      && side * (position.x - wallX) >= 0;
  
    if (crossed) {
      float fraction = (wallX - oldX) / (position.x - oldX);
      float crossingY = oldY + (position.y - oldY) * fraction;
  
      if (fitsOpening(crossingY)) {
        return side;
      }
    }
  
    if (crossed || !fitsOpening(position.y)) {
      position.x = wallX - side * RADIUS;
      velocity.x = -side * abs(velocity.x);
    }
    return 0;
  }

  boolean fitsOpening(float y) {
    return y >= GOAL_TOP + RADIUS && y <= GOAL_BOTTOM - RADIUS;
  }

  void reset() {
    position.x = startX;
    position.y = startY;
    velocity.x = 0;
    velocity.y = 0;
    acceleration.x = 0;
    acceleration.y = 0;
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
