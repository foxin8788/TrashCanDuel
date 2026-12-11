Blower leftBlower;
Blower rightBlower;
int previousFrameTime;
PaperBall[] balls;

// These are the edges of the court.
float LEFT_WALL = 80;
float RIGHT_WALL = 300;
float TOP_WALL = 100;
float BOTTOM_WALL = 380;

// Both goals open at the same height.
float GOAL_TOP = 310;
float GOAL_BOTTOM = 370;

int leftScore = 0;
int rightScore = 0;

boolean gameOver = false;
Blower winner;

void setup() {
  size(400, 400);
  // Start the two players facing each other.
  leftBlower = new Blower(103, 240, 1, color(148, 193, 225));
  rightBlower = new Blower(277, 240, -1, color(240, 178, 126));
  previousFrameTime = millis();
  // Line up three paper balls in the middle.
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

  // Draw a bin in each player's colour.
  fill(leftBlower.bodyColor);
  rect(LEFT_WALL - 46, GOAL_TOP, 46, GOAL_BOTTOM - GOAL_TOP);
  fill(rightBlower.bodyColor);
  rect(RIGHT_WALL, GOAL_TOP, 46, GOAL_BOTTOM - GOAL_TOP);

  // Leave a gap in each side wall for the goal.
  line(LEFT_WALL, TOP_WALL, LEFT_WALL, GOAL_TOP);
  line(LEFT_WALL, GOAL_BOTTOM, LEFT_WALL, BOTTOM_WALL);
  line(RIGHT_WALL, TOP_WALL, RIGHT_WALL, GOAL_TOP);
  line(RIGHT_WALL, GOAL_BOTTOM, RIGHT_WALL, BOTTOM_WALL);

  int now = millis();
  
  // Stop moving everything once someone wins.
  if (!gameOver) {
    updateMatch(now);
  }
  
  // Save the time so we know how long the next frame took.
  previousFrameTime = now;

  leftBlower.display(now);
  rightBlower.display(now);

  drawStamina(85, leftBlower);
  drawStamina(225, rightBlower);
  drawScoreDots(85, leftScore, leftBlower.bodyColor);
  drawScoreDots(225, rightScore, rightBlower.bodyColor);
  
  for (int i = 0; i < balls.length; i++) {
    balls[i].display();
  }
  
  // Draw the trophy on top of the court.
  if (gameOver) {
    drawVictory();
  }
}

void keyPressed() {
  if (gameOver) {
    // R starts a new match after someone wins.
    if (key == 'r' || key == 'R') {
      resetMatch();
    }
  } else {
    setControl(true);
  }
}

void resetMatch() {
  int now = millis();

  // Clear the score and get both sides ready to play again.
  leftScore = 0;
  rightScore = 0;
  gameOver = false;
  winner = null;

  leftBlower.reset(now);
  rightBlower.reset(now);
  resetBalls();
  previousFrameTime = now;
}

void keyReleased() {
  setControl(false);
}

void setControl(boolean held) {
  // Track each key so both players can move at once.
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
  
  // Fill the bar based on how much stamina is left.
  noStroke();
  fill(blower.bodyColor);
  rect(x + 1, 46, 73 * blower.stamina / 100, 5);
}

void drawScoreDots(float x, int score, color teamColor) {
  stroke(60, 55, 50);
  strokeWeight(1);
  
  // Colour in one dot for each point.
  for (int i = 0; i < 3; i++) {
    if (i < score) {
      fill(teamColor);
    } else {
      fill(247, 244, 234);
    }
    ellipse(x + 15 + i * 25, 28, 13, 13);
  }
}

void updateMatch(int now) {
  // Let the players blow before moving the balls.
  leftBlower.update(now, previousFrameTime, balls);
  rightBlower.update(now, previousFrameTime, balls);

  for (int i = 0; i < balls.length; i++) {
    int goal = balls[i].update();

    if (goal != 0) {
      // A ball in the right bin scores for the left player.
      if (goal == 1) {
        leftScore++;
        if (leftScore == 3) {
          winner = leftBlower;
          gameOver = true;
        }
      } else {
        rightScore++;
        if (rightScore == 3) {
          winner = rightBlower;
          gameOver = true;
        }
      }

      if (!gameOver) {
        resetBalls();
      }
      // Only count one goal in this frame.
      break;
    }
  }
}

void resetBalls() {
  for (int i = 0; i < balls.length; i++) {
    balls[i].reset();
  }
}

void drawVictory() {
  stroke(60, 55, 50);
  strokeWeight(2);
  fill(247, 244, 234);
  rect(134, 139, 112, 111);

  noFill();
  ellipse(174, 168, 18, 16);
  ellipse(206, 168, 18, 16);
  fill(winner.bodyColor);
  ellipse(190, 168, 38, 29);
  rect(187, 180, 6, 14);
  rect(178, 194, 24, 6);

  // Show the key to play again.
  fill(60, 55, 50);
  textSize(19);
  text("R", 184, 231);
}
