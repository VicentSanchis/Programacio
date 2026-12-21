Panells909 ui;

boolean modeConfiguracio = true;
float midaCercle = 120;
boolean mostrarEixos = true;
int comptadorExecucions = 0;
color colorCercle;

void setup() {
  size(640, 480);
  colorCercle = color(65, 130, 215);
  ui = new Panells909(this, midaCercle, mostrarEixos);
}

void draw() {
  background(240);

  fill(25);
  textAlign(LEFT, TOP);
  textSize(20);
  text("Panells per estats — Mode: " + (modeConfiguracio ? "CONFIGURACIÓ" : "EXECUCIÓ"), 30, 14);

  textSize(13);
  fill(70);
  text("Mida: " + int(midaCercle) + " px  |  Eixos: " + (mostrarEixos ? "ON" : "OFF") +
       "  |  Execucions: " + comptadorExecucions, 30, 40);

  stroke(180);
  noFill();
  rect(30, 112, 580, 145, 8);

  if (!modeConfiguracio) {
    pushStyle();
    translate(width / 2, 365);

    if (mostrarEixos) {
      stroke(150);
      line(-midaCercle * 0.7f, 0, midaCercle * 0.7f, 0);
      line(0, -midaCercle * 0.7f, 0, midaCercle * 0.7f);
    }

    fill(colorCercle);
    stroke(25);
    strokeWeight(2);
    ellipse(0, 0, midaCercle, midaCercle);
    popStyle();
  } else {
    fill(60);
    textSize(14);
    text("Ajusta els paràmetres al panell de configuració i canvia a 'Panell Execució' per provar-los.",
         30, 315);
  }

  ui.display();
}

void actualitzarModeSketch(boolean esConfiguracio) {
  modeConfiguracio = esConfiguracio;
}

void actualitzarParametresSketch(float novaMida, boolean eixos) {
  midaCercle = constrain(novaMida, 40, 190);
  mostrarEixos = eixos;
}

void registrarExecucioSketch() {
  comptadorExecucions++;
  colorCercle = (comptadorExecucions % 2 == 0) ? color(65, 130, 215) : color(45, 165, 120);
}
