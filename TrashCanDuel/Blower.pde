class Blower {
  PVector position;
  
  // 1 faces right and -1 faces left.
  int facing;
  color bodyColor;
  float moveSpeed = 4;
  boolean upHeld, downHeld;
  float stamina = 100;
  int lastGustTime = -500;
  boolean gustHeld, gustQueued;

  Blower(float x, float y, int direction, color teamColor) {
    position = new PVector(x, y);
    facing = direction;
    bodyColor = teamColor;
  }

  void update(int now, int previousFrame, PaperBall[] balls) {
    // Keep moving while the direction key is held.
    if (upHeld) {
      position.y -= moveSpeed;
    }
    if (downHeld) {
      position.y += moveSpeed;
    }
    // Keep the whole player inside the court.
    position.y = constrain(position.y, 120, 360);
    // Wait half a second after a gust before refilling.
    int refillStart = lastGustTime + 500;
    
    // Only refill for the time that passed this frame.
    if (refillStart < previousFrame) {
      refillStart = previousFrame;
    }
    if (now > refillStart) {
      stamina = constrain(stamina + (now - refillStart) * 0.025f, 0, 100);
    }
    
    // A gust costs 20 stamina.
    if (gustQueued && stamina >= 20) {
      blow(now, balls);
    }
    gustQueued = false;
  }
  void blow(int now, PaperBall[] balls) {
    stamina -= 20;
    lastGustTime = now;
    
    // Start the gust at the player's mouth.
    float mouthX = position.x + facing * 13;
    for (int i = 0; i < balls.length; i++) {
      float dx = balls[i].position.x - mouthX;
      float dy = balls[i].position.y - position.y;
      float distance = sqrt(dx * dx + dy * dy);
      
      // Only push balls that are close and in front.
      if (dx * facing > 0 && distance <= 180) {
        balls[i].acceleration.x += dx / distance * 4;
        balls[i].acceleration.y += dy / distance * 4;
      }
    }
  }
  void setGustKey(boolean held) {
    // Holding the key only gives one gust per press.
    if (held && !gustHeld) {
      gustQueued = true;
    }
    gustHeld = held;
  }

  void display(int now) {
    float x = position.x;
    float y = position.y;

    stroke(60, 55, 50);
    strokeWeight(2);
    fill(bodyColor);
    ellipse(x, y, 30, 40);
    
    // Put the eye and mouth on the side facing the court.
    fill(255);
    ellipse(x + 5 * facing, y - 8, 9, 11);
    fill(60, 55, 50);
    ellipse(x + 7 * facing, y - 8, 3, 4);
    ellipse(x + 12 * facing, y + 5, 8, 6);
    
    // Flash an arrow right after a gust.
    if (!gameOver && now - lastGustTime < 140) {
      float arrowTip = x + 47 * facing;
      float arrowHead = x + 40 * facing;
      line(x + 21 * facing, y + 5, arrowTip, y + 5);
      line(arrowTip, y + 5, arrowHead, y);
      line(arrowTip, y + 5, arrowHead, y + 10);
    }
  }
  
  void reset(int now) {
    // Go back to the starting spot with full stamina.
    position.y = 240;
    stamina = 100;
    lastGustTime = now - 500;
    
    // Clear the keys held at the end of the last match.
    upHeld = false;
    downHeld = false;
    gustHeld = false;
    gustQueued = false;
  }
}
