import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;

void setup() {
  String ruta = sketchPath("alumne.bin");

  String nom = "Carla Ruiz";
  int edat = 20;
  float notaFinal = 8.75f;

  // 1. Escriptura en format binari
  try {
    DataOutputStream dos = new DataOutputStream(new FileOutputStream(ruta));
    dos.writeUTF(nom);
    dos.writeInt(edat);
    dos.writeFloat(notaFinal);
    dos.close();
    println("Dades de l'alumne guardades en alumne.bin");
  } catch (IOException e) {
    println("Error en escriure alumne.bin: " + e.getMessage());
  }

  // 2. Lectura respectant l'ordre exacte (UTF -> int -> float)
  try {
    DataInputStream dis = new DataInputStream(new FileInputStream(ruta));
    String nomLlegit = dis.readUTF();
    int edatLlegida = dis.readInt();
    float notaLlegida = dis.readFloat();
    dis.close();

    System.out.printf("Dades recuperades -> Nom: %s | Edat: %d | Nota final: %.2f%n",
                      nomLlegit, edatLlegida, notaLlegida);
  } catch (IOException e) {
    println("Error en llegir alumne.bin: " + e.getMessage());
  }
}
