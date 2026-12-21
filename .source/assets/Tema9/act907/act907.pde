Conversor907 ui;

String missatgeSortida = "Introdueix una temperatura en ºC (-273.15 a 10000).";
boolean esError = false;

void setup() {
  size(640, 480);
  ui = new Conversor907(this);
  ui.actualitzarSortida(missatgeSortida, false);
}

void draw() {
  background(242);

  fill(25);
  textAlign(LEFT, TOP);
  textSize(22);
  text("Conversor de temperatura (ºC → ºF)", 35, 28);

  // Indicador visual addicional en el llenç (complementa el Textlabel de ControlP5)
  fill(esError ? color(190, 35, 35) : color(25, 110, 175));
  textSize(14);
  text("Estat: " + (esError ? "Error de validació" : "Llest / Vàlid"), 35, 245);

  ui.display();
}

void calcularTemperatura(String textEntrada) {
  String net = (textEntrada == null) ? "" : textEntrada.trim();

  if (net.isEmpty()) {
    esError = true;
    missatgeSortida = "Error: el camp no pot estar buit.";
    ui.actualitzarSortida(missatgeSortida, true);
    return;
  }

  try {
    float celsius = Float.parseFloat(net.replace(",", "."));

    if (Float.isNaN(celsius) || Float.isInfinite(celsius)) {
      esError = true;
      missatgeSortida = "Error: el valor introduït no és un número finit.";
      ui.actualitzarSortida(missatgeSortida, true);
      return;
    }

    if (celsius < -273.15f || celsius > 10000f) {
      esError = true;
      missatgeSortida = "Error: fora de rang (ha d'estar entre -273.15 ºC i 10000 ºC).";
      ui.actualitzarSortida(missatgeSortida, true);
      return;
    }

    float fahrenheit = celsiusAFahrenheit(celsius);
    esError = false;
    missatgeSortida = nf(celsius, 1, 2) + " ºC  =  " + nf(fahrenheit, 1, 2) + " ºF";
    ui.actualitzarSortida(missatgeSortida, false);
  } catch (NumberFormatException e) {
    esError = true;
    missatgeSortida = "Error: '" + net + "' no té un format numèric vàlid.";
    ui.actualitzarSortida(missatgeSortida, true);
  }
}

float celsiusAFahrenheit(float c) {
  return (c * 9.0f / 5.0f) + 32.0f;
}
