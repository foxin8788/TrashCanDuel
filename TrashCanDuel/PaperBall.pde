class PaperBall {
  PVector position;

  PaperBall(float x, float y) {
    position = new PVector(x, y);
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
