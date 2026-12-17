import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;

void setup() {
  Path rutaText = Paths.get(sketchPath("config_log.txt"));
  String rutaBin = sketchPath("puntuacions.bin");

  int[] puntuacions = {120, 340, 580, 910};

  // 1. Fitxer de text (Java NIO) per a informació llegible / registre
  try {
    Files.writeString(rutaText, "Sessió iniciada en mode normal.\nNivell: Intermedi\n");
    String textLlegit = Files.readString(rutaText);
    println("--- CONTINGUT DEL FITXER DE TEXT ---");
    print(textLlegit);
  } catch (IOException e) {
    println("Error amb el fitxer de text: " + e.getMessage());
  }

  // 2. Fitxer binari (DataOutputStream / DataInputStream) per a dades numèriques denses
  try {
    DataOutputStream dos = new DataOutputStream(new FileOutputStream(rutaBin));
    dos.writeInt(puntuacions.length);
    for (int p : puntuacions) {
      dos.writeInt(p);
    }
    dos.close();

    DataInputStream dis = new DataInputStream(new FileInputStream(rutaBin));
    int quantitat = dis.readInt();
    println("--- PUNTUACIONS DEL FITXER BINARI ---");
    for (int i = 0; i < quantitat; i++) {
      println("Puntuació " + (i + 1) + ": " + dis.readInt());
    }
    dis.close();
  } catch (IOException e) {
    println("Error amb el fitxer binari: " + e.getMessage());
  }

  println("\nJustificació: Fem servir text per a registres llegibles i configuració, i binari per a dades numèriques compactes i d'accés directe per tipus.");
}
