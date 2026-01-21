void setup() {
  size(600, 600);
  background(135, 206, 235); // sky blue
  noStroke();
}

void draw() {
  background(135, 206, 235);

  // Ground
  fill(255);
  rect(0, 450, width, 150);

  // Snowman body
  fill(255);
  ellipse(300, 420, 180, 180); // bottom
  ellipse(300, 300, 140, 140); // middle
  ellipse(300, 200, 100, 100); // head

  // Eyes
  fill(0);
  ellipse(285, 190, 8, 8);
  ellipse(315, 190, 8, 8);

  // Nose (carrot)
  fill(255, 140, 0);
  triangle(300, 205, 300, 215, 340, 210);

  // Buttons
  fill(0);
  ellipse(300, 280, 8, 8);
  ellipse(300, 310, 8, 8);
  ellipse(300, 340, 8, 8);
}
