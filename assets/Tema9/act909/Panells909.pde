import controlP5.*; //<>//

class Panells909 implements ControlListener {
  private final act909 sketch;
  private final ControlP5 cp5;

  private Button btnPanellConfig;
  private Button btnPanellExec;

  private Slider sldMida;
  private Toggle tglEixos;

  private Button btnExecutar;
  private Textlabel lblResumExec;

  private boolean modeConfig = true;
  private boolean llest = false;

  Panells909(PApplet p, float midaInicial, boolean eixosInicials) {
    if (!(p instanceof act909)) {
      throw new IllegalArgumentException("Panells909 requereix una instància d'act909.");
    }
    sketch = (act909) p;

    cp5 = new ControlP5(sketch);
    cp5.setFont(sketch.createFont("SansSerif", 12, true));

    btnPanellConfig = cp5.addButton("MODE_CONFIG")
                         .setPosition(30, 66)
                         .setSize(165, 34)
                         .setLabel("Panell Configuració");

    btnPanellExec = cp5.addButton("MODE_EXEC")
                       .setPosition(208, 66)
                       .setSize(165, 34)
                       .setLabel("Panell Execució");

    sldMida = cp5.addSlider("MIDA")
                 .setPosition(50, 136)
                 .setSize(240, 24)
                 .setRange(40, 190)
                 .setLabel("Mida de la figura");
    sldMida.setColorCaptionLabel(sketch.color(25));
    sldMida.setBroadcast(false);
    sldMida.setValue(midaInicial);
    sldMida.setBroadcast(true);

    tglEixos = cp5.addToggle("EIXOS")
                  .setPosition(50, 192)
                  .setSize(56, 24)
                  .setLabel("Mostrar eixos guia");
    tglEixos.setColorLabel(sketch.color(25));
    tglEixos.setBroadcast(false);
    tglEixos.setState(eixosInicials);
    tglEixos.setBroadcast(true);

    btnExecutar = cp5.addButton("EXECUTAR")
                     .setPosition(50, 136)
                     .setSize(180, 38)
                     .setLabel("Executar acció");

    lblResumExec = cp5.addTextlabel("RESUM_EXEC")
                      .setPosition(50, 192)
                      .setSize(520, 40)
                      .setFont(sketch.createFont("SansSerif", 14, true))
                      .setColorValue(sketch.color(25, 90, 150))
                      .setText("Cap acció executada encara.");

    cp5.addListener(this);
    llest = true;

    establirMode(true);
  }

  void establirMode(boolean esConfiguracio) {
    modeConfig = esConfiguracio;
    aplicarVisibilitatBlocs();
    sketch.actualitzarModeSketch(modeConfig);
  }

  private void aplicarVisibilitatBlocs() {
    if (modeConfig) {
      sldMida.show();
      tglEixos.show();
      btnExecutar.hide();
      lblResumExec.hide();
    } else {
      sldMida.hide();
      tglEixos.hide();
      btnExecutar.show();
      lblResumExec.show();
    }
  }

  @Override
  public void controlEvent(ControlEvent theEvent) {
    if (!llest || theEvent == null || !theEvent.isController()) return;

    String nom = theEvent.getController().getName();
    if ("MODE_CONFIG".equals(nom)) {
      establirMode(true);
    } else if ("MODE_EXEC".equals(nom)) {
      establirMode(false);
    } else if ("MIDA".equals(nom) || "EIXOS".equals(nom)) {
      float m = sldMida.getValue();
      boolean e = tglEixos.getState();
      sketch.actualitzarParametresSketch(m, e);
    } else if ("EXECUTAR".equals(nom)) {
      sketch.registrarExecucioSketch();
      lblResumExec.setText("Execucions acumulades: " + sketch.comptadorExecucions +
                           " | Mida activa: " + int(sketch.midaCercle) + " px");
    }
  }

  void display() {
    btnPanellConfig.show();
    btnPanellExec.show();
  }
}
