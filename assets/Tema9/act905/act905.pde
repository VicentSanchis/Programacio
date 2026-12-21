FormulariLogin905 loginUI;

String missatgeEstat = "Introdueix l'usuari i la contrasenya.";
color colorMissatge;

// Credencials d'exemple per a la validació
final String USUARI_ESPERAT = "admin";
final String CONTRASENYA_ESPERADA = "1234";

void setup() {
  size(640, 480);
  colorMissatge = color(45);
  loginUI = new FormulariLogin905(this);
}

void draw() {
  background(242);

  // Títol del formulari
  fill(25);
  textAlign(CENTER, CENTER);
  textSize(24);
  text("Accés al sistema", width / 2, 42);

  // Missatge de retroalimentació en pantalla
  fill(colorMissatge);
  textSize(17);
  text(missatgeEstat, width / 2, 345);

  loginUI.display();
}

void validarCredencials(String usuari, String contrasenya) {
  String u = (usuari == null) ? "" : usuari.trim();
  String p = (contrasenya == null) ? "" : contrasenya.trim();

  if (u.isEmpty() || p.isEmpty()) {
    colorMissatge = color(190, 35, 35);
    if (u.isEmpty() && p.isEmpty()) {
      missatgeEstat = "Error: cal omplir l'usuari i la contrasenya.";
    } else if (u.isEmpty()) {
      missatgeEstat = "Error: el camp d'usuari no pot estar buit.";
    } else {
      missatgeEstat = "Error: el camp de contrasenya no pot estar buit.";
    }
    return;
  }

  if (u.equals(USUARI_ESPERAT) && p.equals(CONTRASENYA_ESPERADA)) {
    colorMissatge = color(25, 130, 60);
    missatgeEstat = "Accés correcte. Benvingut/da, " + u + ".";
  } else {
    colorMissatge = color(190, 35, 35);
    missatgeEstat = "Error: usuari o contrasenya incorrectes.";
  }
}

void restablirEstatMissatge() {
  colorMissatge = color(45);
  missatgeEstat = "Camps netejats. Introdueix l'usuari i la contrasenya.";
}
