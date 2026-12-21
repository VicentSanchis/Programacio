import processing.core.PApplet;
import processing.core.PVector;

public class Arquer extends Tropa {
  private int fletxes;
  private float radiAbast;

  public Arquer(PVector posicio, float salutMaxima, String nom) {
    this(posicio, salutMaxima, nom, 24, 150f);
  }

  public Arquer(PVector posicio, float salutMaxima, String nom, int fletxes, float radiAbast) {
    super(posicio, salutMaxima, 75, 1.5f, 16, nom);
    this.fletxes = Math.max(0, fletxes);
    this.radiAbast = Math.max(0, radiAbast);
  }

  public void dispararFletxa(Tropa objectiu) {
    if (!estaViva() || fletxes <= 0 || objectiu == null) return;
    fletxes--;
    objectiu.rebreDany(atac);
  }

  @Override
  public void atacar(Tropa objectiu) {
    dispararFletxa(objectiu);
  }

  @Override
  public void actualitza(PApplet app) {
    if (!estaViva()) return;
    // Oscil·lació vertical lleugera per simular vigilància a la muralla
    posicio.y += PApplet.sin(app.frameCount * 0.04f + posicio.x * 0.01f) * 0.6f;
  }

  @Override
  public void dibuixa(PApplet app) {
    app.pushStyle();
    app.noFill();
    app.stroke(120, 220, 140, 85);
    app.ellipse(posicio.x, posicio.y, radiAbast * 2, radiAbast * 2);
    app.popStyle();
    dibuixaBase(app, app.color(65, 175, 105));
  }
}
