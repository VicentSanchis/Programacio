import controlP5.*;

class FormulariLogin905 implements ControlListener {
  private final act905 sketch;
  private final ControlP5 cp5;
  private final Textfield txtUsuari;
  private final Textfield txtContrasenya;
  private final Button btnEntrar;
  private final Button btnNetejar;

  FormulariLogin905(PApplet p) {
    if (!(p instanceof act905)) {
      throw new IllegalArgumentException("FormulariLogin905 requereix una instància d'act905.");
    }
    this.sketch = (act905) p;

    cp5 = new ControlP5(sketch);
    cp5.setFont(sketch.createFont("SansSerif", 13, true));
    cp5.addListener(this);

    int ampleCamp = 240;
    int xCentrat = (sketch.width - ampleCamp) / 2;

    txtUsuari = cp5.addTextfield("USUARI")
                   .setPosition(xCentrat, 105)
                   .setSize(ampleCamp, 36)
                   .setLabel("Usuari")
                   .setAutoClear(false)
                   .setColor(sketch.color(15))
                   .setColorBackground(sketch.color(255))
                   .setColorForeground(sketch.color(110))
                   .setColorCaptionLabel(sketch.color(25));

    txtContrasenya = cp5.addTextfield("CONTRASENYA")
                       .setPosition(xCentrat, 185)
                       .setSize(ampleCamp, 36)
                       .setLabel("Contrasenya")
                       .setAutoClear(false)
                       .setPasswordMode(true)
                       .setColor(sketch.color(15))
                       .setColorBackground(sketch.color(255))
                       .setColorForeground(sketch.color(110))
                       .setColorCaptionLabel(sketch.color(25));

    btnEntrar = cp5.addButton("ENTRAR")
                   .setPosition(xCentrat, 265)
                   .setSize(112, 38)
                   .setLabel("Entrar");

    btnNetejar = cp5.addButton("NETEJAR")
                    .setPosition(xCentrat + ampleCamp - 112, 265)
                    .setSize(112, 38)
                    .setLabel("Netejar");
  }

  @Override
  public void controlEvent(ControlEvent theEvent) {
    if (!theEvent.isController()) return;

    String nom = theEvent.getController().getName();
    switch (nom) {
      case "ENTRAR":
        enviarFormulari();
        break;
      case "NETEJAR":
        netejarCamps();
        break;
    }
  }

  private void enviarFormulari() {
    sketch.validarCredencials(txtUsuari.getText(), txtContrasenya.getText());
  }

  private void netejarCamps() {
    txtUsuari.setText("");
    txtContrasenya.setText("");
    sketch.restablirEstatMissatge();
  }

  void display() {
    txtUsuari.show();
    txtContrasenya.show();
    btnEntrar.show();
    btnNetejar.show();
  }
}
