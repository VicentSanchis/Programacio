import java.util.ArrayList;

ArrayList<Tropa> tropes;

void setup() {
  size(820, 480);
  tropes = new ArrayList<Tropa>();

  // Upcasting cap a ArrayList<Tropa> barrejant constructors sobrecarregats
  tropes.add(new Infanteria(new PVector(150, 150), 130, "Alabarders"));
  tropes.add(new Infanteria(new PVector(150, 290), 180, "Guàrdia Reial", 3, true));

  tropes.add(new Arquer(new PVector(360, 150), 85, "Ballesters"));
  tropes.add(new Arquer(new PVector(360, 290), 95, "Tiradors d'Elit", 45, 240f));

  tropes.add(new Cavalleria(new PVector(590, 150), 160, "Genets"));
  tropes.add(new Cavalleria(new PVector(590, 290), 220, "Càrrega de Ferro", 6.5f, 2.2f));

  println("=== INSPECCIÓ DE TROPES (instanceof + downcasting) ===");
  for (Tropa t : tropes) {
    String linia = t.getEstat();

    if (t instanceof Infanteria) {
      Infanteria inf = (Infanteria) t;
      linia += " | Infanteria (escut=" + inf.getNivellEscut() + ", tortuga=" + inf.isFormacioTortuga() + ")";
    } else if (t instanceof Arquer) {
      Arquer arq = (Arquer) t;
      linia += " | Arquer (fletxes=" + arq.getFletxes() + ", abast=" + arq.getRadiAbast() + ")";
    } else if (t instanceof Cavalleria) {
      Cavalleria cav = (Cavalleria) t;
      linia += " | Cavalleria (velCarrega=" + cav.getVelocitatCarrega() + ", bonus=" + cav.getBonusImpacte() + ")";
    }

    println(linia);
  }
}

void draw() {
  background(28, 33, 40);

  for (Tropa t : tropes) {
    t.dibuixa(this);
  }

  fill(230);
  textAlign(LEFT, TOP);
  textSize(14);
  text("Activitat 1002 — Unitats: " + tropes.size() + " (detall a la consola)", 20, 20);
}
