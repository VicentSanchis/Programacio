import processing.core.PApplet;
import processing.core.PVector;

public class Infanteria extends Tropa {
  private int nivellEscut;
  private boolean formacioTortuga;

  public Infanteria(PVector posicio, float salutMaxima, String nom) {
    this(posicio, salutMaxima, nom, 1, false);
  }

  public Infanteria(PVector posicio, float salutMaxima, String nom, int nivellEscut, boolean formacioTortuga) {
    super(posicio, salutMaxima, 60, 1.2f, 14, nom);
    this.nivellEscut = Math.max(0, nivellEscut);
    this.formacioTortuga = formacioTortuga;
  }

  public void activarTortuga() {
    if (!formacioTortuga) {
      formacioTortuga = true;
      velocitat *= 0.5f;
    }
  }

  @Override
  public void rebreDany(float quantitat) {
    float reduccio = nivellEscut * 1.5f + (formacioTortuga ? quantitat * 0.4f : 0f);
    float danyFinal = Math.max(1f, quantitat - reduccio);
    super.rebreDany(danyFinal);
  }

  @Override
  public void actualitza(PApplet app) {
    if (!estaViva()) return;
    // Petit desplaçament de patrulla horitzontal dins del sector
    posicio.x += velocitat * 0.35f;
    if (posicio.x > app.width - 60) {
      posicio.x = 60;
    }
  }

  @Override
  public void dibuixa(PApplet app) {
    dibuixaBase(app, app.color(70, 130, 210));
    if (formacioTortuga) {
      app.pushStyle();
      app.noFill();
      app.stroke(120, 210, 255);
      app.strokeWeight(2.5f);
      app.ellipse(posicio.x, posicio.y, 34, 34);
      app.popStyle();
    }
  }
}
