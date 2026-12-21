import controlP5.*;

class TaulerSimulacio910 implements ControlListener {
  private final act910 sketch;
  private final ControlP5 cp5;

  private Textfield txtEtiqueta;
  private Slider sldVelocitat;
  private RadioButton rbColor;
  private Button btnAplicar;
  private Button btnReiniciar;

  private Textlabel lblEstat;
  private Textarea txtRegistre;

  private final StringBuilder historial = new StringBuilder();
  private boolean llest = false;

  TaulerSimulacio910(PApplet p, String etiquetaIni, float velIni, int modeColorIni) {
    if (!(p instanceof act910)) {
      throw new IllegalArgumentException("TaulerSimulacio910 requereix una instància d'act910.");
    }
    sketch = (act910) p;

    cp5 = new ControlP5(sketch);
    cp5.setFont(sketch.createFont("SansSerif", 11, true));

    // 1. Textfield
    txtEtiqueta = cp5.addTextfield("ETIQUETA")
                     .setPosition(20, 48)
                     .setSize(180, 32)
                     .setLabel("Etiqueta")
                     .setAutoClear(false)
                     .setColor(sketch.color(15))
                     .setColorBackground(sketch.color(255))
                     .setColorForeground(sketch.color(110))
                     .setColorCaptionLabel(sketch.color(25));
    txtEtiqueta.setText(etiquetaIni);

    // 2. Slider
    sldVelocitat = cp5.addSlider("VELOCITAT")
                      .setPosition(20, 114)
                      .setSize(180, 22)
                      .setRange(0.5f, 12.0f)
                      .setLabel("Velocitat");
    sldVelocitat.setColorCaptionLabel(sketch.color(25));
    sldVelocitat.setBroadcast(false);
    sldVelocitat.setValue(velIni);
    sldVelocitat.setBroadcast(true);

    // 3. RadioButton
    rbColor = cp5.addRadioButton("MODE_COLOR")
                 .setPosition(20, 172)
                 .setSize(18, 18)
                 .setItemsPerRow(1)
                 .setSpacingRow(8)
                 .setColorLabel(sketch.color(25));
    rbColor.addItem("BLAU", 1);
    rbColor.addItem("VERD", 2);
    rbColor.addItem("FUCSIA", 3);
    rbColor.deactivateAll();
    if (modeColorIni >= 1 && modeColorIni <= 3) {
      rbColor.activate(modeColorIni - 1);
    }

    // 4. Botons d'acció
    btnAplicar = cp5.addButton("APLICAR")
                    .setPosition(20, 280)
                    .setSize(86, 36)
                    .setLabel("Aplicar");

    btnReiniciar = cp5.addButton("REINICIAR")
                      .setPosition(114, 280)
                      .setSize(86, 36)
                      .setLabel("Reiniciar");

    // Sortida d'estat i registre d'esdeveniments
    lblEstat = cp5.addTextlabel("LBL_ESTAT")
                  .setPosition(225, 322)
                  .setSize(510, 24)
                  .setFont(sketch.createFont("SansSerif", 12, true))
                  .setColorValue(sketch.color(30, 80, 130))
                  .setText("");

    txtRegistre = cp5.addTextarea("REGISTRE")
                     .setPosition(225, 350)
                     .setSize(510, 108)
                     .setFont(sketch.createFont("SansSerif", 11))
                     .setLineHeight(15)
                     .setColor(sketch.color(25))
                     .setColorBackground(sketch.color(255))
                     .setColorForeground(sketch.color(180));

    cp5.addListener(this);
    llest = true;

    afegirRegistre("Sistema inicialitzat.");
  }

  private int obtenirModeColorSeleccionat() {
    float val = rbColor.getValue();
    int mode = (int) val;
    return (mode >= 1 && mode <= 3) ? mode : 1;
  }

  void actualitzarEstat(String text, boolean esError) {
    lblEstat.setColorValue(esError ? sketch.color(190, 35, 35) : sketch.color(30, 80, 130));
    lblEstat.setText(text);
  }

  void afegirRegistre(String linia) {
    historial.append("• ").append(linia).append("\n");
    txtRegistre.setText(historial.toString());
    txtRegistre.scroll(1.0f);
  }

  @Override
  public void controlEvent(ControlEvent theEvent) {
    if (!llest || theEvent == null || !theEvent.isController()) return;

    String nom = theEvent.getController().getName();
    if ("APLICAR".equals(nom)) {
      delegarAplicacio();
    } else if ("REINICIAR".equals(nom)) {
      delegarReinici();
    }
  }

  private void delegarAplicacio() {
    sketch.aplicarParametresSimulacio(
      txtEtiqueta.getText(),
      sldVelocitat.getValue(),
      obtenirModeColorSeleccionat()
    );
  }

  private void delegarReinici() {
    txtEtiqueta.setText(sketch.ETIQUETA_DEF);

    sldVelocitat.setBroadcast(false);
    sldVelocitat.setValue(sketch.VELOCITAT_DEF);
    sldVelocitat.setBroadcast(true);

    rbColor.deactivateAll();
    rbColor.activate(sketch.MODE_COLOR_DEF - 1);

    sketch.reiniciarSimulacio();
  }

  void display() {
    txtEtiqueta.show();
    sldVelocitat.show();
    rbColor.show();
    btnAplicar.show();
    btnReiniciar.show();
    lblEstat.show();
    txtRegistre.show();
  }
}
