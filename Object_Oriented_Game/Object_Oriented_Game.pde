TimeCycle time;
boolean playing = true;
int caught = 0;
float hookY = 200;

Fish[] fishList = new Fish[5]; //array of fish objects

void setup() {
  size(400, 400);
  time = new TimeCycle();
  for (int i = 0; i < 5; i++) { 
    fishList[i] = new Fish(30, 15);
  }
}

void draw() {
  
  time.update(); //make time progress
  time.display(); //display sun and movement
  
  fill(88, 58, 27); //fishing rod
  rect(231, 50, 5, 65); 
  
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
  
  hookY = constrain(mouseY, 155, height - 20); //fishing line 
  stroke(255);
  strokeWeight(2);
  line(233, 50, 245, 80);   
  line(245, 80, 245, hookY); 

  noStroke(); //hook
  fill(185, 39, 39);
  ellipse(245, hookY, 10, 10);   
  
  for (int i = 0; i < fishList.length; i++) { //displaying and moving fish
   if (playing) fishList[i].move(); //only moves fish while game is active
    fishList[i].display();

    if (dist(fishList[i].position.x, fishList[i].position.y, 245, hookY) < 20) { //checking if fish are caught
      fishList[i].position.x = -50; //resetting caught fish
      fishList[i].position.y = random(160, height - 50);
      caught++; //incrementing counter per fish caught
    } 
    if (fishList[i].position.x > width + 50) playing = false; //if fish escapes game ends
    if (caught == 30) playing = false; //caught 30 fish game ends
  }
   if (!playing) { //win/lose condition texts
    fill(0, 200); //filter to see text better
    rect(0, 0, width, height);
    fill(255);
    textSize(28);
    textAlign(CENTER);
    if (caught == 30) text("You Caught 30 fish!", width/2, height/2 - 10); //if you catch 15 fish you win!
    else text("A Fish Escaped!", width/2, height/2 - 10); //if a fish escapes you lose!
  }
}  

void keyPressed() { //when you press any key restart the game
  if (!playing) {
    playing = true;
    caught = 0;
    for (int i = 0; i < fishList.length; i++) {
      fishList[i] = new Fish(30, 15);
      }
    time.reset(); 
    }
  }
