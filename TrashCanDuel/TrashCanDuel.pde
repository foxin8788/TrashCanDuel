Blower leftBlower;
Blower rightBlower;

void setup() {
  size(400, 400);
  leftBlower = new Blower(103, 240, 1, color(148, 193, 225));
  rightBlower = new Blower(277, 240, -1, color(240, 178, 126));
}

void draw() {
  background(247, 244, 234);
  noStroke();
  fill(233, 226, 211);
  rect(80, 100, 220, 280);

  leftBlower.update();
  rightBlower.update();
  leftBlower.display();
  rightBlower.display();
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
  }
}
