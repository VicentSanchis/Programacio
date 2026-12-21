import processing.core.*; //<>//
import controlP5.*;

public class Botons  implements ControlListener {
  private act901 sketch;
  private ControlP5 cp5;
  private Button btn1, btn2, btn3, btn4;

  public Botons (PApplet parent) {
    sketch = (act901)parent;
    cp5 = new ControlP5(sketch);
    cp5.setFont(sketch.createFont("DejaVu Sans Light", 12, true));
    cp5.addListener(this);
    btn1 = cp5.addButton("COLOR")
              .setPosition(20, 20)
              .setSize(140, 40)
              .setLabel("Alternar color");
    
    btn2 = cp5.addButton("NOM")
              .setPosition(173, 20)
              .setSize(140, 40)
              .setLabel("Demanar nom");
              
    btn3 = cp5.addButton("CERCLE")
              .setPosition(326, 20)
              .setSize(140, 40)
              .setLabel("Nou cercle");
              
    btn4 = cp5.addButton("SORTIR")
              .setPosition(479, 20)
              .setSize(140, 40)
              .setLabel("Tancar");
  }

  public void controlEvent(ControlEvent theEvent) {

    if (!theEvent.isController())
      return;

    String nom = theEvent.getController().getName();
    switch (nom) {
      case "COLOR":
        sketch.alternarColorFons();
      break;
    
      case "NOM":
        sketch.demanarNomISaludar();
      break;
      
      case "CERCLE":
        sketch.afegirCercleContrastat();
      break;
      
      case "SORTIR":
        sketch.tancarAplicacio();
      break;
    }
  }

  public void display() {
    btn1.show();
    btn2.show();
    btn3.show();
    btn4.show();
  }
}
