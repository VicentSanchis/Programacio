import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardOpenOption;
import java.io.IOException;
import java.util.List;

Path rutaLog;

void setup() {
  size(500, 300);
  rutaLog = Paths.get(sketchPath("clics.log"));
  println("Fes clic per registrar coordenades. Prem 'L' per veure el log.");
}

void draw() {
  background(245);
}

void mousePressed() {
  try {
    String linia = "Clic a (" + mouseX + ", " + mouseY + ")\n";
    Files.writeString(
      rutaLog,
      linia,
      StandardOpenOption.CREATE,
      StandardOpenOption.APPEND
    );
    println("Registrat: " + linia.trim());
  } catch (IOException e) {
    println("Error escrivint al log: " + e.getMessage());
  }
}

void keyPressed() {
  if (key == 'L' || key == 'l') {
    try {
      if (!Files.exists(rutaLog)) {
        println("Encara no existeix el fitxer clics.log.");
        return;
      }
      List<String> linies = Files.readAllLines(rutaLog);
      println("--- TOTAL DE CLICS REGISTRATS: " + linies.size() + " ---");
      for (int i = 0; i < linies.size(); i++) {
        println((i + 1) + ". " + linies.get(i));
      }
    } catch (IOException e) {
      println("Error llegint el log: " + e.getMessage());
    }
  }
}
