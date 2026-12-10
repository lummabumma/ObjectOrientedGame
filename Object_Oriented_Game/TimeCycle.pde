class TimeCycle {
  float sunY; //variable for sun on y axis
  
  TimeCycle() {
  sunY = 50;
  }

void update() {
  sunY += 0.2; //speed that sun sets
  if (sunY > height + 50) {
    sunY = 50;
  }
}
void display() {
  if (sunY < height/2) {
    background(92, 123, 183); //daytime
  } else {
    background(10, 10, 40); //nighttime
}
  noStroke();
  fill(255, 220, 50);
  ellipse(350, sunY, 50, 50); //sun
}

void reset() {
  sunY = 50; //reset sun back to 50
    }
  }
