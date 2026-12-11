class Blower {
  PVector position;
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

  void update(int now, int previousFrame) {
    if (upHeld) {
      position.y -= moveSpeed;
    }
    if (downHeld) {
      position.y += moveSpeed;
    }

    position.y = constrain(position.y, 120, 360);
    int refillStart = lastGustTime + 500;
    if (refillStart < previousFrame) {
      refillStart = previousFrame;
    }
    if (now > refillStart) {
      stamina = constrain(stamina + (now - refillStart) * 0.025f, 0, 100);
    }

    if (gustQueued && stamina >= 20) {
      stamina -= 20;
      lastGustTime = now;
    }
    gustQueued = false;
  }
  void setGustKey(boolean held) {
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

    fill(255);
    ellipse(x + 5 * facing, y - 8, 9, 11);
    fill(60, 55, 50);
    ellipse(x + 7 * facing, y - 8, 3, 4);
    ellipse(x + 12 * facing, y + 5, 8, 6);
    
    if (now - lastGustTime < 140) {
      float arrowTip = x + 47 * facing;
      float arrowHead = x + 40 * facing;
      line(x + 21 * facing, y + 5, arrowTip, y + 5);
      line(arrowTip, y + 5, arrowHead, y);
      line(arrowTip, y + 5, arrowHead, y + 10);
    }
  }
}
