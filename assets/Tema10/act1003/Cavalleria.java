import processing.core.PApplet;
import processing.core.PVector;

public class Cavalleria extends Tropa {
  private float velocitatCarrega;
  private float bonusImpacte;

  public Cavalleria(PVector posicio, float salutMaxima, String nom) {
    this(posicio, salutMaxima, nom, 4.8f, 1.6f);
  }

  public Cavalleria(PVector posicio, float salutMaxima, String nom, float velocitatCarrega, float bonusImpacte) {
    super(posicio, salutMaxima, 120, 2.8f, 22, nom);
    this.velocitatCarrega = Math.max(0, velocitatCarrega);
    this.bonusImpacte = Math.max(1f, bonusImpacte);
  }

  @Override
  public void atacar(Tropa objectiu) {
    if (!estaViva() || objectiu == null || !objectiu.estaViva()) return;
    objectiu.rebreDany(atac * bonusImpacte);
  }

  @Override
  public void actualitza(PApplet app) {
    if (!estaViva()) return;
    posicio.x += velocitatCarrega * 0.45f;
    if (posicio.x > app.width - 50) {
      posicio.x = 50;
    }
  }

  @Override
  public void dibuixa(PApplet app) {
    dibuixaBase(app, app.color(215, 145, 55));
    app.pushStyle();
    app.stroke(255, 210, 110);
    app.line(posicio.x - 14, posicio.y + 14, posicio.x + 14, posicio.y - 14);
    app.popStyle();
  }
}
