ControlsRGBA906 controls;

// Valors inicials RGBA
final int R_INICIAL = 100;
final int G_INICIAL = 150;
final int B_INICIAL = 200;
final int A_INICIAL = 255;

int rAct = R_INICIAL;
int gAct = G_INICIAL;
int bAct = B_INICIAL;
int aAct = A_INICIAL;

void setup() {
  size(640, 480);
  controls = new ControlsRGBA906(this, R_INICIAL, G_INICIAL, B_INICIAL, A_INICIAL);
}

void draw() {
  // Fons neutre de referència per apreciar la transparència (alpha)
  background(240);

  // Quadre de fons / mostra amb el color RGBA actual
  noStroke();
  fill(color(rAct, gAct, bAct, aAct));
  rect(225, 45, 385, 295, 10);

  // Etiqueta amb els valors numèrics actuals
  fill(20);
  textAlign(LEFT, TOP);
  textSize(16);
  text("RGBA actual -> R: " + rAct + " | G: " + gAct + " | B: " + bAct + " | A: " + aAct,
       225, 358);

  controls.display();
}

void actualitzarColorRGBA(int r, int g, int b, int a) {
  this.rAct = constrain(r, 0, 255);
  this.gAct = constrain(g, 0, 255);
  this.bAct = constrain(b, 0, 255);
  this.aAct = constrain(a, 0, 255);
}
