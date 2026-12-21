import java.util.ArrayList;

ArrayList<Tropa> unitats;

void setup() {
  size(900, 520);
  unitats = new ArrayList<Tropa>();

  unitats.add(new Infanteria(new PVector(120, 140), 130, "Alabarders"));
  unitats.add(new Infanteria(new PVector(180, 230), 180, "Guàrdia Reial", 3, true));
  unitats.add(new Arquer(new PVector(360, 160), 90, "Ballesters", 30, 140f));
  unitats.add(new Cavalleria(new PVector(220, 340), 160, "Genets", 5.2f, 1.8f));
  unitats.add(new Comandant(new PVector(460, 280), 260, "Lord d'Acer", 110f, 1.35f));

  println("=== ESTAT INICIAL (POLIMORFISME) ===");
  for (Tropa u : unitats) {
    println(u.getEstat());
  }
}

void draw() {
  background(24, 29, 36);

  // Un sol bucle polimòrfic: sense instanceof ni downcasting
  for (Tropa u : unitats) {
    u.actualitza(this);
    u.dibuixa(this);
  }

  fill(235);
  textAlign(LEFT, TOP);
  textSize(14);
  text("Activitat 1003 — Unitats actives: " + unitats.size() + " | [Clic] Aplica impacte de prova", 20, 18);
}

void mousePressed() {
  for (Tropa u : unitats) {
    u.rebreImpacte(12);
    println(u.getEstat());
  }
}
