Blower leftBlower;
Blower rightBlower;
int previousFrameTime;
PaperBall[] balls;
float LEFT_WALL = 80;
float RIGHT_WALL = 300;
float TOP_WALL = 100;
float BOTTOM_WALL = 380;
float GOAL_TOP = 310;
float GOAL_BOTTOM = 370;

int leftScore = 0;
int rightScore = 0;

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
  
  stroke(60, 55, 50);
  strokeWeight(2);

  fill(leftBlower.bodyColor);
  rect(LEFT_WALL - 46, GOAL_TOP, 46, GOAL_BOTTOM - GOAL_TOP);
  fill(rightBlower.bodyColor);
  rect(RIGHT_WALL, GOAL_TOP, 46, GOAL_BOTTOM - GOAL_TOP);

  line(LEFT_WALL, TOP_WALL, LEFT_WALL, GOAL_TOP);
  line(LEFT_WALL, GOAL_BOTTOM, LEFT_WALL, BOTTOM_WALL);
  line(RIGHT_WALL, TOP_WALL, RIGHT_WALL, GOAL_TOP);
  line(RIGHT_WALL, GOAL_BOTTOM, RIGHT_WALL, BOTTOM_WALL);

  int now = millis();

  leftBlower.update(now, previousFrameTime, balls);
  rightBlower.update(now, previousFrameTime, balls);
  previousFrameTime = now;
  
  for (int i = 0; i < balls.length; i++) {
    int goal = balls[i].update();
  
    if (goal != 0) {
      if (goal == 1) {
        leftScore++;
      } else {
        rightScore++;
      }
  
      for (int j = 0; j < balls.length; j++) {
        balls[j].reset();
      }
      break;
    }
  }

  leftBlower.display(now);
  rightBlower.display(now);

  drawStamina(85, leftBlower);
  drawStamina(225, rightBlower);
  drawScoreDots(85, leftScore, leftBlower.bodyColor);
  drawScoreDots(225, rightScore, rightBlower.bodyColor);
  
  for (int i = 0; i < balls.length; i++) {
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

void drawScoreDots(float x, int score, color teamColor) {
  stroke(60, 55, 50);
  strokeWeight(1);

  for (int i = 0; i < 3; i++) {
    if (i < score) {
      fill(teamColor);
    } else {
      fill(247, 244, 234);
    }
    ellipse(x + 15 + i * 25, 28, 13, 13);
  }
}
