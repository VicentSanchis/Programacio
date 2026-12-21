import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.io.IOException;
import java.util.List;
import java.util.ArrayList;

void setup() {
  Path rutaEntrada = Paths.get(sketchPath("entrada.txt"));
  Path rutaResultat = Paths.get(sketchPath("resultat.txt"));

  try {
    List<String> linies = Files.readAllLines(rutaEntrada);

    int sumaEnters = 0;
    double producteDecimals = 1.0;
    boolean hiHaDecimals = false;
    List<String> liniesInvertides = new ArrayList<String>();

    for (String linia : linies) {
      String neta = linia.trim();
      if (neta.isEmpty()) {
        continue;
      }

      // 1. Classificació i càlcul numèric
      if (esEnter(neta)) {
        sumaEnters += Integer.parseInt(neta);
      } else if (esDecimal(neta)) {
        producteDecimals *= Double.parseDouble(neta);
        hiHaDecimals = true;
      }

      // 2. Inversió de la línia
      liniesInvertides.add(invertirCadena(neta));
    }

    if (!hiHaDecimals) {
      producteDecimals = 0.0;
    }

    // 3. Preparació i escriptura del fitxer de sortida
    StringBuilder informe = new StringBuilder();
    informe.append("=== RESUM NUMÈRIC ===\n");
    informe.append("Suma d'enters: ").append(sumaEnters).append("\n");
    informe.append("Producte de decimals: ").append(producteDecimals).append("\n\n");
    informe.append("=== LÍNIES INVERTIDES ===\n");
    for (String inv : liniesInvertides) {
      informe.append(inv).append("\n");
    }

    Files.writeString(rutaResultat, informe.toString());
    println("Processament completat. Resultat guardat a resultat.txt");
  } catch (IOException e) {
    println("Error en processar els fitxers: " + e.getMessage());
  }
}

boolean esEnter(String s) {
  try {
    Integer.parseInt(s);
    return true;
  } catch (NumberFormatException e) {
    return false;
  }
}

boolean esDecimal(String s) {
  if (!s.contains(".") && !s.contains(",")) {
    return false;
  }
  try {
    Double.parseDouble(s.replace(',', '.'));
    return true;
  } catch (NumberFormatException e) {
    return false;
  }
}

String invertirCadena(String text) {
  return new StringBuilder(text).reverse().toString();
}
