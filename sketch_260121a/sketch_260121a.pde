// Snow variables
int numFlakes = 150;
float[] snowX = new float[numFlakes];
float[] snowY = new float[numFlakes];
float[] snowSpeed = new float[numFlakes];

void setup() {
  size(600, 600);
  noStroke();

  // Initialize snowflakes
  for (int i = 0; i < numFlakes; i++) {
    snowX[i] = random(width);
    snowY[i] = random(height);
    snowSpeed[i] = random(1, 3);
  }
}

void draw() {
  background(135, 206, 235); // sky blue

  // Falling snow
  fill(255);
  for (int i = 0; i < numFlakes; i++) {
    ellipse(snowX[i], snowY[i], 4, 4);
    snowY[i] += snowSpeed[i];

    // Reset snowflake when it reaches the ground
    if (snowY[i] > height) {
      snowY[i] = 0;
      snowX[i] = random(width);
    }
  }

  // Ground
  rect(0, 450, width, 150);

  // Snowman body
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
