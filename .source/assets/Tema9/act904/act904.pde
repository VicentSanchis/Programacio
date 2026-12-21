Opcions opcions;
PFont font;

void setup() {
  size(640, 480);
  opcions = new Opcions(this);
  font = createFont ("DejaVu Sans", 32);
  textFont (font);
}

void draw() {
  background(100);
  opcions.display();
  font = opcions.getFont();
  textFont(font);
  textAlign(CENTER);
  textSize(32);
  text("Loren ipsum dolor sit amet", width/2, height/2+50);
}
