Blower leftBlower;
Blower rightBlower;
int previousFrameTime;
PaperBall[] balls;
float LEFT_WALL = 80;
float RIGHT_WALL = 300;
float TOP_WALL = 100;
float BOTTOM_WALL = 380;

void setup() {
  size(400, 400);
  leftBlower = new Blower(103, 240, 1, color(148, 193, 225));
  rightBlower = new Blower(277, 240, -1, color(240, 178, 126));
  previousFrameTime = millis();
  balls = new PaperBall[3];
  balls[0] = new PaperBall(190, 210);
  balls[1] = new PaperBall(190, 240);
  balls[2] = new PaperBall(190, 270);
}

void draw() {
  background(247, 244, 234);
  noStroke();
  fill(233, 226, 211);
  rect(80, 100, 220, 280);

  int now = millis();

  leftBlower.update(now, previousFrameTime, balls);
  rightBlower.update(now, previousFrameTime, balls);
  previousFrameTime = now;

  leftBlower.display(now);
  rightBlower.display(now);

  drawStamina(85, leftBlower);
  drawStamina(225, rightBlower);
  
  for (int i = 0; i < balls.length; i++) {
    balls[i].update();
    balls[i].display();
  }
}

void keyPressed() {
  setControl(true);
}

void keyReleased() {
  setControl(false);
}

void setControl(boolean held) {
  if (key == CODED) {
    if (keyCode == UP) {
      leftBlower.upHeld = held;
    } else if (keyCode == DOWN) {
      leftBlower.downHeld = held;
    }
  } else if (key == 'w' || key == 'W') {
    rightBlower.upHeld = held;
  } else if (key == 's' || key == 'S') {
    rightBlower.downHeld = held;
  }else if (key == ' ') {
    leftBlower.setGustKey(held);
  } else if (key == 'f' || key == 'F') {
    rightBlower.setGustKey(held);
  } 
}

void drawStamina(float x, Blower blower) {
  stroke(60, 55, 50);
  strokeWeight(1);
  noFill();
  rect(x, 45, 75, 7);

  noStroke();
  fill(blower.bodyColor);
  rect(x + 1, 46, 73 * blower.stamina / 100, 5);
}
