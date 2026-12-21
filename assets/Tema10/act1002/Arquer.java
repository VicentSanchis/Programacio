import processing.core.PApplet;
import processing.core.PVector;

public class Arquer extends Tropa {
  private int fletxes;
  private float radiAbast;

  public Arquer(PVector posicio, float salutMaxima, String nom) {
    this(posicio, salutMaxima, nom, 24, 190f);
  }

  public Arquer(PVector posicio, float salutMaxima, String nom, int fletxes, float radiAbast) {
    super(posicio, salutMaxima, 75, 1.7f, 16, nom);
    this.fletxes = Math.max(0, fletxes);
    this.radiAbast = Math.max(0, radiAbast);
  }

  public void dispararFletxa(Tropa objectiu) {
    if (!estaViva() || fletxes <= 0 || objectiu == null) return;
    fletxes--;
    objectiu.rebreDany(atac);
  }

  public void recarregarFletxes(int quantitat) {
    if (quantitat > 0) {
      fletxes += quantitat;
    }
  }

  @Override
  public void atacar(Tropa objectiu) {
    dispararFletxa(objectiu);
  }

  public int getFletxes() {
    return fletxes;
  }

  public float getRadiAbast() {
    return radiAbast;
  }

  @Override
  public void dibuixa(PApplet app) {
    app.pushStyle();
    app.noFill();
    app.stroke(120, 220, 140, 90);
    app.ellipse(posicio.x, posicio.y, radiAbast * 2, radiAbast * 2);
    app.popStyle();
    super.dibuixa(app);
  }
}
