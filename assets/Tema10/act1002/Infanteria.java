import processing.core.PApplet;
import processing.core.PVector;

public class Infanteria extends Tropa {
  private int nivellEscut;
  private boolean formacioTortuga;

  public Infanteria(PVector posicio, float salutMaxima, String nom) {
    this(posicio, salutMaxima, nom, 1, false);
  }

  public Infanteria(PVector posicio, float salutMaxima, String nom, int nivellEscut, boolean formacioTortuga) {
    super(posicio, salutMaxima, 60, 1.4f, 14, nom);
    this.nivellEscut = Math.max(0, nivellEscut);
    this.formacioTortuga = formacioTortuga;
  }

  public void activarTortuga() {
    this.formacioTortuga = true;
    this.velocitat *= 0.5f;
  }

  @Override
  public void rebreDany(float quantitat) {
    float reduccio = nivellEscut * 1.5f + (formacioTortuga ? quantitat * 0.4f : 0f);
    float danyFinal = Math.max(1f, quantitat - reduccio);
    super.rebreDany(danyFinal);
  }

  public int getNivellEscut() {
    return nivellEscut;
  }

  public boolean isFormacioTortuga() {
    return formacioTortuga;
  }

  @Override
  public void dibuixa(PApplet app) {
    super.dibuixa(app);
    if (formacioTortuga) {
      app.pushStyle();
      app.noFill();
      app.stroke(80, 180, 255);
      app.strokeWeight(2);
      app.ellipse(posicio.x, posicio.y, 32, 32);
      app.popStyle();
    }
  }
}
