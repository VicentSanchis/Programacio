import processing.core.PApplet;
import processing.core.PVector;

public class Cavalleria extends Tropa {
  private float velocitatCarrega;
  private float bonusImpacte;

  public Cavalleria(PVector posicio, float salutMaxima, String nom) {
    this(posicio, salutMaxima, nom, 4.8f, 1.6f);
  }

  public Cavalleria(PVector posicio, float salutMaxima, String nom, float velocitatCarrega, float bonusImpacte) {
    super(posicio, salutMaxima, 120, 3.2f, 22, nom);
    this.velocitatCarrega = Math.max(0, velocitatCarrega);
    this.bonusImpacte = Math.max(1f, bonusImpacte);
  }

  public void carregar(PVector desti) {
    float velAnterior = this.velocitat;
    this.velocitat = this.velocitatCarrega;
    moure(desti);
    this.velocitat = velAnterior;
  }

  @Override
  public void atacar(Tropa objectiu) {
    if (!estaViva() || objectiu == null || !objectiu.estaViva()) return;
    objectiu.rebreDany(atac * bonusImpacte);
  }

  public float getVelocitatCarrega() {
    return velocitatCarrega;
  }

  public float getBonusImpacte() {
    return bonusImpacte;
  }
}
