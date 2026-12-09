class Fish {
  float sizeX;
  float sizeY;
  PVector position;
  PVector velocity;
  PVector acceleration;
  
  Fish(float tempSizeX, float tempSizeY) {
    sizeX = tempSizeX;
    sizeY = tempSizeY;
    position = new PVector(-50, random(160, height - 50)); //fish start off screen
    velocity = new PVector(random(1, 2), 0); 
    acceleration = new PVector(0.01, 0.01);
  }
  
  void move() { 
    position.add(velocity); //moving the fish
  }
  
  void display() {
    fill(47, 89, 193); //fish bodies
    noStroke();
    ellipse(position.x, position.y, sizeX, sizeY);
    
    triangle(position.x - sizeX/2, position.y, position.x - sizeX/2 - 8, //fish tails
    position.y - 6, position.x - sizeX/2 - 8, position.y + 6);
    
    fill(0);
    ellipse(position.x + sizeX/4, position.y - 2, 4, 4); //fish eyes
  }
}
