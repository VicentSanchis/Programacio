import controlP5.*;

class GestorRegistres908 implements ControlListener {
  private final act908 sketch;
  private final ControlP5 cp5;

  private final Textfield txtRegistre;
  private final Button btnAfegir;
  private final Button btnNetejar;
  private final Button btnReiniciar;

  GestorRegistres908(PApplet p) {
    if (!(p instanceof act908)) {
      throw new IllegalArgumentException("GestorRegistres908 requereix una instància d'act908.");
    }
    this.sketch = (act908) p;

    cp5 = new ControlP5(sketch);
    cp5.setFont(sketch.createFont("SansSerif", 12, true));
    cp5.addListener(this);

    txtRegistre = cp5.addTextfield("REGISTRE")
                       .setPosition(35, 65)
                       .setSize(390, 36)
                       .setLabel("Nou registre / tasca / puntuació")
                       .setAutoClear(false)
                       .setColor(sketch.color(15))
                       .setColorBackground(sketch.color(255))
                       .setColorForeground(sketch.color(110))
                       .setColorCaptionLabel(sketch.color(25));

    btnAfegir = cp5.addButton("AFEGIR")
                   .setPosition(35, 128)
                   .setSize(120, 36)
                   .setLabel("Afegir");

    btnNetejar = cp5.addButton("NETEJAR_CAMPS")
                    .setPosition(168, 128)
                    .setSize(145, 36)
                    .setLabel("Netejar camps");

    btnReiniciar = cp5.addButton("REINICIAR_ESTAT")
                       .setPosition(326, 128)
                       .setSize(145, 36)
                       .setLabel("Reiniciar estat");
  }

  @Override
  public void controlEvent(ControlEvent theEvent) {
    if (!theEvent.isController()) return;

    String nom = theEvent.getController().getName();
    switch (nom) {
      case "AFEGIR":
        executarAfegir();
        break;
      case "NETEJAR_CAMPS":
        executarNetejarCamps();
        break;
      case "REINICIAR_ESTAT":
        executarReiniciarEstat();
        break;
    }
  }

  private void executarAfegir() {
    sketch.afegirRegistre(txtRegistre.getText());
  }

  private void executarNetejarCamps() {
    txtRegistre.setText("");
    sketch.marcarCampsNetejats();
  }

  private void executarReiniciarEstat() {
    txtRegistre.setText("");
    sketch.reiniciarEstatRegistres();
  }

  void display() {
    txtRegistre.show();
    btnAfegir.show();
    btnNetejar.show();
    btnReiniciar.show();
  }
}
