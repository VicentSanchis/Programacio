import controlP5.*;

class ControlsRGBA906 implements ControlListener {
  private final act906 sketch;
  private final ControlP5 cp5;

  private final Slider sldRoig;
  private final Slider sldVerd;
  private final Slider sldBlau;
  private final Slider sldAlpha;
  private final Button btnReiniciar;

  private final int rInit, gInit, bInit, aInit;
  private int rVal, gVal, bVal, aVal;
  private boolean reiniciant = false;

  ControlsRGBA906(PApplet p, int rIni, int gIni, int bIni, int aIni) {
    if (!(p instanceof act906)) {
      throw new IllegalArgumentException("ControlsRGBA906 requereix una instància d'act906.");
    }
    this.sketch = (act906) p;

    this.rInit = rIni; this.gInit = gIni; this.bInit = bIni; this.aInit = aIni;
    this.rVal  = rIni; this.gVal  = gIni; this.bVal  = bIni; this.aVal  = aIni;

    cp5 = new ControlP5(sketch);
    cp5.setFont(sketch.createFont("SansSerif", 11, true));
    cp5.addListener(this);

    sldRoig  = crearSlider("ROIG",  "ROIG (0-255)",  25,  50, rVal);
    sldVerd  = crearSlider("VERD",  "VERD (0-255)",  25, 108, gVal);
    sldBlau  = crearSlider("BLAU",  "BLAU (0-255)",  25, 166, bVal);
    sldAlpha = crearSlider("ALPHA", "ALPHA (0-255)", 25, 224, aVal);

    btnReiniciar = cp5.addButton("REINICIAR")
                      .setPosition(25, 290)
                      .setSize(170, 38)
                      .setLabel("Reiniciar");
  }

  private Slider crearSlider(String nom, String etiqueta, int x, int y, int valorInicial) {
    Slider s = cp5.addSlider(nom)
                  .setPosition(x, y)
                  .setSize(170, 24)
                  .setRange(0, 255)
                  .setValue(valorInicial)
                  .setLabel(etiqueta);
    s.setColorCaptionLabel(sketch.color(20));
    return s;
  }

  @Override
  public void controlEvent(ControlEvent theEvent) {
    if (!theEvent.isController()) return;
    if (reiniciant) return;

    String nom = theEvent.getController().getName();
    switch (nom) {
      case "ROIG":
        rVal = (int) theEvent.getValue();
        sketch.actualitzarColorRGBA(rVal, gVal, bVal, aVal);
        break;
      case "VERD":
        gVal = (int) theEvent.getValue();
        sketch.actualitzarColorRGBA(rVal, gVal, bVal, aVal);
        break;
      case "BLAU":
        bVal = (int) theEvent.getValue();
        sketch.actualitzarColorRGBA(rVal, gVal, bVal, aVal);
        break;
      case "ALPHA":
        aVal = (int) theEvent.getValue();
        sketch.actualitzarColorRGBA(rVal, gVal, bVal, aVal);
        break;
      case "REINICIAR":
        reiniciarValors();
        break;
    }
  }

  private void reiniciarValors() {
    reiniciant = true;
    rVal = rInit;
    gVal = gInit;
    bVal = bInit;
    aVal = aInit;

    sldRoig.setValue(rVal);
    sldVerd.setValue(gVal);
    sldBlau.setValue(bVal);
    sldAlpha.setValue(aVal);
    reiniciant = false;

    sketch.actualitzarColorRGBA(rVal, gVal, bVal, aVal);
  }

  void display() {
    sldRoig.show();
    sldVerd.show();
    sldBlau.show();
    sldAlpha.show();
    btnReiniciar.show();
  }
}
