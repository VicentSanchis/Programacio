import processing.core.PApplet;
import processing.core.PVector;

public final class Comandant extends Tropa {
  private float radiMoral;
  private float bonusAtacAliat;

  public Comandant(PVector posicio, float salutMaxima, String nom) {
    this(posicio, salutMaxima, nom, 130f, 1.25f);
  }

  public Comandant(PVector posicio, float salutMaxima, String nom, float radiMoral, float bonusAtacAliat) {
    super(posicio, salutMaxima, 220, 2.0f, 28, nom);
    this.radiMoral = Math.max(0f, radiMoral);
    this.bonusAtacAliat = Math.max(1f, bonusAtacAliat);
  }

  @Override
  public void actualitza(PApplet app) {
    if (!estaViva()) return;
    // El comandant avança lentament i manté el focus al centre del sector
    posicio.x += velocitat * 0.2f;
    if (posicio.x > app.width - 80) {
      posicio.x = 80;
    }
  }

  @Override
  public void dibuixa(PApplet app) {
    // Reutilitza la base del pare i afegeix l'aura d'elit
    super.dibuixaBase(app, app.color(195, 65, 85));
    app.pushStyle();
    app.noFill();
    app.stroke(255, 205, 60, 140);
    app.strokeWeight(2);
    app.ellipse(posicio.x, posicio.y, radiMoral * 2, radiMoral * 2);
    app.popStyle();
  }
}
