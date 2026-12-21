GestorRegistres908 ui;

ArrayList<String> registres = new ArrayList<String>();
String missatgeTemporal = "Afegeix un ítem o puntuació per començar.";
boolean esError = false;

void setup() {
  size(640, 480);
  ui = new GestorRegistres908(this);
}

void draw() {
  background(242);

  fill(25);
  textAlign(LEFT, TOP);
  textSize(22);
  text("Gestor de registres", 35, 22);

  // Missatge temporal d'estat o error
  fill(esError ? color(190, 35, 35) : color(25, 115, 65));
  textSize(14);
  text(missatgeTemporal, 35, 180);

  // Llista acumulada en memòria
  fill(25);
  textSize(16);
  text("Registres acumulats (" + registres.size() + "):", 35, 215);

  textSize(14);
  int y = 246;
  for (int i = 0; i < registres.size(); i++) {
    text((i + 1) + ". " + registres.get(i), 48, y);
    y += 22;
    if (y > height - 28) {
      text("... (" + (registres.size() - i) + " més)", 48, y);
      break;
    }
  }

  ui.display();
}

void afegirRegistre(String textEntrada) {
  String net = (textEntrada == null) ? "" : textEntrada.trim();

  if (net.isEmpty()) {
    esError = true;
    missatgeTemporal = "Error: no es pot afegir un registre buit.";
    return;
  }

  registres.add(net);
  esError = false;
  missatgeTemporal = "Registre #" + registres.size() + " afegit correctament.";
}

void marcarCampsNetejats() {
  esError = false;
  missatgeTemporal = "Camps buidats; es conserva l'acumulat (" + registres.size() + " registres).";
}

void reiniciarEstatRegistres() {
  registres.clear();
  esError = false;
  missatgeTemporal = "Estat reiniciat: llista buida i valors inicials restaurats.";
}
