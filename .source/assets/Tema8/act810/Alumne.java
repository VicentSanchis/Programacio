import java.io.Serializable;

public class Alumne implements Serializable {
  private static final long serialVersionUID = 1L;

  private String nom;
  private String cognom;
  private int edat;

  public Alumne(String nom, String cognom, int edat) {
    this.nom = nom;
    this.cognom = cognom;
    this.edat = edat;
  }

  public String getNom() {
    return nom;
  }

  public String getCognom() {
    return cognom;
  }

  public int getEdat() {
    return edat;
  }

  @Override
  public String toString() {
    return cognom + ", " + nom + " (" + edat + " anys)";
  }
}
