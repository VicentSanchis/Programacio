TaulerSimulacio910 ui;

// Estat per defecte de la simulació
final String ETIQUETA_DEF = "Orbital A";
final float VELOCITAT_DEF = 3.5f;
final int MODE_COLOR_DEF = 1; // 1: Blau, 2: Verd, 3: Fúcsia

String etiquetaAct = ETIQUETA_DEF;
float velocitatAct = VELOCITAT_DEF;
int modeColorAct = MODE_COLOR_DEF;

float posX = 255;
boolean esError = false;
String missatgeEstat = "Llest. Ajusta paràmetres i prem Aplicar.";

void setup() {
  size(760, 480);
  ui = new TaulerSimulacio910(this, ETIQUETA_DEF, VELOCITAT_DEF, MODE_COLOR_DEF);
  ui.actualitzarEstat(missatgeEstat, false);
}

void draw() {
  background(242);

  // Actualització cinemàtica de l'element en el llenç
  actualitzarSimulacio();

  // Capçalera del tauler
  fill(25);
  textAlign(LEFT, TOP);
  textSize(20);
  text("Activitat 910 — Tauler interactiu de simulació", 225, 16);

  // Marc del llenç de simulació
  stroke(180);
  fill(255);
  rect(225, 48, 510, 230, 8);

  // Dibuix de la simulació
  pushStyle();
  noStroke();
  fill(obtenirColorMode(modeColorAct));
  ellipse(posX, 160, 44, 44);

  fill(25);
  textAlign(CENTER, TOP);
  textSize(14);
  text(etiquetaAct + "  |  vel: " + nf(velocitatAct, 1, 1) + " px/f", 480, 62);
  popStyle();

  // Resum d'estat en el llenç
  fill(esError ? color(190, 35, 35) : color(30, 80, 130));
  textAlign(LEFT, TOP);
  textSize(13);
  text("Estat: " + missatgeEstat, 225, 288, 510, 32);

  ui.display();
}

void actualitzarSimulacio() {
  posX += velocitatAct;
  if (posX > 712) {
    posX = 248;
  }
}

color obtenirColorMode(int mode) {
  switch (mode) {
    case 2:  return color(40, 165, 110);
    case 3:  return color(215, 65, 155);
    default: return color(55, 120, 210);
  }
}

void aplicarParametresSimulacio(String novaEtiqueta, float novaVelocitat, int nouModeColor) {
  String net = (novaEtiqueta == null) ? "" : novaEtiqueta.trim();

  if (net.isEmpty()) {
    esError = true;
    missatgeEstat = "Error: l'etiqueta no pot estar buida.";
    ui.actualitzarEstat(missatgeEstat, true);
    ui.afegirRegistre("ERROR -> etiqueta buida.");
    return;
  }

  if (net.length() > 24) {
    esError = true;
    missatgeEstat = "Error: l'etiqueta admet màxim 24 caràcters.";
    ui.actualitzarEstat(missatgeEstat, true);
    ui.afegirRegistre("ERROR -> etiqueta massa llarga (" + net.length() + ").");
    return;
  }

  if (Float.isNaN(novaVelocitat) || novaVelocitat < 0.5f || novaVelocitat > 12.0f) {
    esError = true;
    missatgeEstat = "Error: velocitat fora de rang (0.5 - 12.0).";
    ui.actualitzarEstat(missatgeEstat, true);
    ui.afegirRegistre("ERROR -> velocitat invàlida.");
    return;
  }

  etiquetaAct = net;
  velocitatAct = novaVelocitat;
  modeColorAct = (nouModeColor >= 1 && nouModeColor <= 3) ? nouModeColor : MODE_COLOR_DEF;

  esError = false;
  missatgeEstat = "Paràmetres aplicats ('" + etiquetaAct + "', vel " + nf(velocitatAct, 1, 1) + ").";
  ui.actualitzarEstat(missatgeEstat, false);
  ui.afegirRegistre("APLICAR -> '" + etiquetaAct + "', v=" + nf(velocitatAct, 1, 1) + ", color=" + modeColorAct);
}

void reiniciarSimulacio() {
  etiquetaAct = ETIQUETA_DEF;
  velocitatAct = VELOCITAT_DEF;
  modeColorAct = MODE_COLOR_DEF;
  posX = 255;

  esError = false;
  missatgeEstat = "Simulació reiniciada als valors per defecte.";
  ui.actualitzarEstat(missatgeEstat, false);
  ui.afegirRegistre("REINICI -> valors per defecte restaurats.");
}
