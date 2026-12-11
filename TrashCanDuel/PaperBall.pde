class PaperBall {
  PVector position;
  PVector velocity = new PVector();
  PVector acceleration = new PVector();
  float RADIUS = 6;
  float startX, startY;


  PaperBall(float x, float y) {
    position = new PVector(x, y);
    
    // Save this ball's starting spot for later.
    startX = x;
    startY = y;
  }
  
  int update() {
    // Save the old spot to check if the ball crossed a goal line.
    float oldX = position.x;
    float oldY = position.y;
    
    velocity.add(acceleration);
    
    // Slow the ball down a little each frame.
    velocity.mult(0.99f);
    
    // Keep the ball from going too fast.
    float speed = sqrt(velocity.x * velocity.x + velocity.y * velocity.y);
    if (speed > 8) {
      velocity.mult(8 / speed);
    }
  
    position.add(velocity);
    
    // Clear the push so it only acts once.
    acceleration.x = 0;
    acceleration.y = 0;
    
    // Bounce off the top and bottom walls.
    if (position.y < TOP_WALL + RADIUS) {
      position.y = TOP_WALL + RADIUS;
      velocity.y = abs(velocity.y);
    } else if (position.y > BOTTOM_WALL - RADIUS) {
      position.y = BOTTOM_WALL - RADIUS;
      velocity.y = -abs(velocity.y);
    }
    
    // Check for a goal or a bounce near either side wall.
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
      // Find the ball's height right as it crosses the line.
      float fraction = (wallX - oldX) / (position.x - oldX);
      float crossingY = oldY + (position.y - oldY) * fraction;
  
      if (fitsOpening(crossingY)) {
        // -1 means left goal and 1 means right goal.
        return side;
      }
    }
    
    // Bounce back if the ball hits the wall or the edge of the goal.
    if (crossed || !fitsOpening(position.y)) {
      position.x = wallX - side * RADIUS;
      velocity.x = -side * abs(velocity.x);
    }
    return 0;
  }

  boolean fitsOpening(float y) {
    // Leave enough room for the whole ball to fit.
    return y >= GOAL_TOP + RADIUS && y <= GOAL_BOTTOM - RADIUS;
  }

  void reset() {
    // Put the ball back where it started and stop it.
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
    
    // Draw a crease so it looks like crumpled paper.
    line(x - 3, y - 1, x - 1, y + 2);
    line(x - 1, y + 2, x + 3, y);
  }
  
}
