import java.io.DataInputStream;
import java.io.IOException;
import java.io.FileInputStream;

void setup() {
  String ruta = sketchPath("alumne.bin");

  // S'ha escrit: writeUTF(nom), writeInt(edat), writeFloat(notaFinal)
  // Ara intentem llegir primer un int en lloc d'un UTF:
  try {
    DataInputStream dis = new DataInputStream(new FileInputStream(ruta));

    // Llegir 4 bytes com a int quan els primers bytes corresponen a la longitud/caràcters UTF
    int valorIncorrecte = dis.readInt();
    println("Lectura alterada (readInt primer): " + valorIncorrecte);

    dis.close();
  } catch (IOException e) {
    println("S'ha produït un error/excepció per desalineació de bytes: " + e.getMessage());
  }

  /*
   * Explicació tècnica:
   * Els fitxers binaris són seqüències pures de bytes sense metadades ni noms de camp.
   * Si alterem l'ordre o el tipus de lectura, el flux interpreta bytes d'un tipus com si
   * foren d'un altre, provocant valors absurds, pèrdua de sincronització o excepcions.
   */
}
