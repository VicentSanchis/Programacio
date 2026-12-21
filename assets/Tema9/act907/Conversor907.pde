import controlP5.*;

class Conversor907 implements ControlListener {
  private final act907 sketch;
  private final ControlP5 cp5;
  private final Textfield txtCelsius;
  private final Button btnCalcular;
  private final Textlabel lblResultat;

  Conversor907(PApplet p) {
    if (!(p instanceof act907)) {
      throw new IllegalArgumentException("Conversor907 requereix una instància d'act907.");
    }
    this.sketch = (act907) p;

    cp5 = new ControlP5(sketch);
    cp5.setFont(sketch.createFont("SansSerif", 13, true));
    cp5.addListener(this);

    txtCelsius = cp5.addTextfield("CELSIUS")
                    .setPosition(35, 95)
                    .setSize(260, 38)
                    .setLabel("Temperatura (ºC)")
                    .setAutoClear(false)
                    .setColor(sketch.color(15))
                    .setColorBackground(sketch.color(255))
                    .setColorForeground(sketch.color(110))
                    .setColorCaptionLabel(sketch.color(25));

    btnCalcular = cp5.addButton("CALCULAR")
                     .setPosition(315, 95)
                     .setSize(140, 38)
                     .setLabel("Calcular");

    lblResultat = cp5.addTextlabel("RESULTAT")
                     .setPosition(35, 185)
                     .setSize(570, 45)
                     .setFont(sketch.createFont("SansSerif", 16, true))
                     .setColorValue(sketch.color(25, 110, 175))
                     .setText("");
  }

  @Override
  public void controlEvent(ControlEvent theEvent) {
    if (!theEvent.isController()) return;

    if (theEvent.getController().getName().equals("CALCULAR")) {
      sketch.calcularTemperatura(txtCelsius.getText());
    }
  }

  void actualitzarSortida(String text, boolean esError) {
    lblResultat.setColorValue(esError ? sketch.color(190, 35, 35) : sketch.color(25, 110, 175));
    lblResultat.setText(text);
  }

  void display() {
    txtCelsius.show();
    btnCalcular.show();
    lblResultat.show();
  }
}
