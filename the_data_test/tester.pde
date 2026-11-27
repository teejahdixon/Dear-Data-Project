class monster{
float x;
float y;
float size;
color colour1;
color colour2;
float eyes;

  monster(float xPos, float yPos, float shapeSize, color c1, color c2, float level) {
    x = xPos;
    y = yPos;
    size = shapeSize;
    colour1 = c1;
    colour2 = c2;
    eyes = level;
  }
  void display() {
    stroke(colour2);
    fill(colour1);
    circle(x, y, eyes);
    fill(colour2);
    circle(x-eyes/4,y-size/10,size);
    circle(x+eyes/4,y-size/10,size);
  }
}
