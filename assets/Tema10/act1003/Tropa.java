import processing.core.PApplet;
import processing.core.PVector;

public abstract class Tropa {
  protected PVector posicio;
  protected float salut;
  protected float salutMaxima;
  protected int cost;
  protected float velocitat;
  protected int atac;
  protected boolean viva;
  private String nom;

  public Tropa(PVector posicio, float salutMaxima, String nom) {
    this(posicio, salutMaxima, 50, 1.5f, 10, nom);
  }

  public Tropa(PVector posicio, float salutMaxima, int cost, float velocitat, int atac, String nom) {
    if (posicio == null) {
      throw new IllegalArgumentException("La posició no pot ser null");
    }
    if (salutMaxima <= 0) {
      throw new IllegalArgumentException("La salut màxima ha de ser > 0");
    }
    this.posicio = posicio.copy();
    this.salutMaxima = salutMaxima;
    this.salut = salutMaxima;
    this.cost = Math.max(0, cost);
    this.velocitat = Math.max(0, velocitat);
    this.atac = Math.max(0, atac);
    this.viva = true;
    this.nom = (nom == null || nom.trim().isEmpty()) ? "Unitat" : nom.trim();
  }

  // Regla comuna bloquejada: no es pot sobreescriure
  public final float calcularPercentatgeSalut() {
    return (salut / salutMaxima) * 100f;
  }

  // Regla d'impacte comuna que delega l'especialització a rebreDany(...)
  public final void rebreImpacte(int dany) {
    if (!estaViva() || dany <= 0) return;
    rebreDany((float) dany);
  }

  public void moure(PVector desti) {
    if (!viva || desti == null) return;
    PVector dir = PVector.sub(desti, posicio);
    if (dir.mag() > velocitat) {
      dir.normalize().mult(velocitat);
      posicio.add(dir);
    } else {
      posicio.set(desti);
    }
  }

  public void atacar(Tropa objectiu) {
    if (!viva || objectiu == null || !objectiu.estaViva()) return;
    objectiu.rebreDany(atac);
  }

  public void rebreDany(float quantitat) {
    if (!viva || quantitat <= 0) return;
    salut -= quantitat;
    if (salut <= 0) {
      salut = 0;
      viva = false;
    }
  }

  public boolean estaViva() {
    return viva && salut > 0;
  }

  public String getNom() {
    return nom;
  }

  public int getCost() {
    return cost;
  }

  public PVector getPosicio() {
    return posicio.copy();
  }

  public String getEstat() {
    return String.format("%s [%.0f/%.0f HP (%.0f%%), cost %d, %s]",
      nom, salut, salutMaxima, calcularPercentatgeSalut(), cost, estaViva() ? "VIVA" : "BAIXA");
  }

  // Mètodes abstractes: cada subclasse defineix el seu comportament
  public abstract void actualitza(PApplet app);
  public abstract void dibuixa(PApplet app);

  protected void dibuixaBase(PApplet app, int colorRell) {
    app.pushStyle();
    app.fill(estaViva() ? colorRell : 95);
    app.stroke(30);
    app.ellipse(posicio.x, posicio.y, 24, 24);
    app.fill(245);
    app.textAlign(PApplet.CENTER, PApplet.BOTTOM);
    app.text(nom, posicio.x, posicio.y - 16);
    app.popStyle();
  }
}
