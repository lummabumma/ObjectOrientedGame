void setup() {
  size(400, 400);
  background(167, 193, 255);
  
}

void draw() {
  
  fill(88, 58, 27);
  rect(231, 50, 5, 65); //fishing rod
  
  fill(200);
  strokeWeight(3);
  rect(190, 90, 20, 50); // fisherman
  ellipse(200, 80, 30, 30);
  rect(210, 100, 25, 5);
  
  noStroke();
  fill(88, 58, 27); //boat colour
  rect(155, 120, 90, 30); // boat
  triangle(155, 120, 130, 120, 155, 150);
  triangle(245, 120, 270, 120, 245, 150);
  
  fill(23, 57, 142); //ocean colour
  rect(0, 150, 400, 400); //ocean
  fill(255);
  
  float hookY = constrain(mouseY, 155, height - 20); //fishing line 
  stroke(255);
  strokeWeight(2);
  line(233, 50, 245, 80);   
  line(245, 80, 245, hookY); 

  noStroke(); //hook
  fill(185, 39, 39);
  ellipse(245, hookY, 10, 10);   
  
}
