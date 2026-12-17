import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.io.IOException;

void setup() {
  String nomJugador = "Laia";
  int puntuacioMaxima = 1450;
  Path ruta = Paths.get(sketchPath("record.txt"));

  try {
    String contingutAEscriure = "Jugador: " + nomJugador + " | Rècord: " + puntuacioMaxima;
    Files.writeString(ruta, contingutAEscriure);
    println("Rècord guardat en: " + ruta);

    String contingutLlegit = Files.readString(ruta);
    println("Contingut recuperat del fitxer -> " + contingutLlegit);
  } catch (IOException e) {
    println("Error d'entrada/eixida en gestionar record.txt: " + e.getMessage());
  }
}
