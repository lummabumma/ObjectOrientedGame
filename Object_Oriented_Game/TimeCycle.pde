class TimeCycle {
  float sunY;
  
  TimeCycle() {
  sunY = 50;
  }

void update() {
  sunY += 0.2;
  if (sunY > height + 50) {
    sunY = 50;
  }
}
void display() {
  if (sunY < height/2) {
    background(167, 193, 255); //daytime
  } else {
    background(10, 10, 40); //nighttime
}
  noStroke();
  fill(255, 220, 50);
  ellipse(350, sunY, 50, 50);
}

void reset() {
  sunY = 50;
    }
  }
