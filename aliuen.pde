float alienX, alienY;   // alien position 
float ease = 0.05;      // how quickly the alien follows 

 

void setup() { 
  size(800, 600); 
  alienX = width/2; 
  alienY = height/2; 

} 

 

void draw() { 
  background(15, 10, 30); 
  stroke(255); 
  strokeWeight(2);
  line(mouseX - 15, mouseY, mouseX + 15, mouseY); 
  line(mouseX, mouseY - 15, mouseX, mouseY + 15); 
  alienX += (mouseX - alienX) * ease; 
  alienY += (mouseY - alienY) * ease; 
  drawAlien(alienX, alienY); 
} 

 

void drawAlien(float x, float y) { 
  pushMatrix(); 
  translate(x, y); 

 

  // Body 
  noStroke(); 
  fill(80, 220, 120); 
  ellipse(0, 0, 80, 100); 

 

  // Head 
  fill(100, 250, 160); 
  ellipse(0, -60, 70, 60); 

 

  // Eyes 
  fill(0); 
  ellipse(-15, -65, 10, 18); 
  ellipse(15, -65, 10, 18); 
  fill(255); 
  ellipse(-13, -68, 4, 6); 
  ellipse(17, -68, 4, 6); 

 

  // Antennae 
  stroke(100, 250, 160); 
  strokeWeight(3); 
  line(-20, -85, -30, -105); 
  line(20, -85, 30, -105); 
  fill(255, 100, 200); 
  noStroke(); 
  ellipse(-30, -105, 10, 10); 
  ellipse(30, -105, 10, 10); 

 

  // Arms 
  fill(80, 220, 120); 
  ellipse(-40, -5, 20, 50); 
  ellipse(40, -5, 20, 50); 

 

  // Legs 
  ellipse(-20, 50, 20, 40); 
  ellipse(20, 50, 20, 40); 
  popMatrix(); 

} 
