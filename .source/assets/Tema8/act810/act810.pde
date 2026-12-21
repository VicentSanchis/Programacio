import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

String rutaFitxer;
List<Alumne> llistaAlumnes;
String bufferEntrada = "";
int estatEntrada = 0; // 0: esperant nom, 1: cognom, 2: edat
String nomTemp = "";
String cognomTemp = "";

void setup() {
  size(600, 220);
  rutaFitxer = sketchPath("alumnes.dat");
  llistaAlumnes = carregarAlumnes();
  mostrarAlumnesOrdenats();
  demanarSeguentDada();
}

void draw() {
  background(245);
  fill(30);
  textSize(15);
  text("Gestió d'alumnes amb serialització (alumnes.dat)", 20, 35);
  text("Alumnes registrats: " + llistaAlumnes.size(), 20, 65);
  text("Escrivint: " + bufferEntrada, 20, 105);
  textSize(12);
  text("Escriu a la finestra i prem INTRO per confirmar cada camp.", 20, 150);
}

void keyPressed() {
  if (key == CODED) {
    return;
  }

  if (key == ENTER || key == RETURN) {
    processarEntrada(bufferEntrada.trim());
    bufferEntrada = "";
  } else if (key == BACKSPACE) {
    if (bufferEntrada.length() > 0) {
      bufferEntrada = bufferEntrada.substring(0, bufferEntrada.length() - 1);
    }
  } else if (key >= ' ') {
    bufferEntrada += key;
  }
}

void processarEntrada(String valor) {
  if (estatEntrada == 0) {
    if (!valor.isEmpty()) {
      nomTemp = valor;
      estatEntrada = 1;
      demanarSeguentDada();
    }
  } else if (estatEntrada == 1) {
    if (!valor.isEmpty()) {
      cognomTemp = valor;
      estatEntrada = 2;
      demanarSeguentDada();
    }
  } else if (estatEntrada == 2) {
    try {
      int edat = Integer.parseInt(valor);
      Alumne nou = new Alumne(nomTemp, cognomTemp, edat);
      llistaAlumnes.add(nou);
      guardarAlumnes(llistaAlumnes);

      println("\nAlumne afegit correctament!");
      mostrarAlumnesOrdenats();

      estatEntrada = 0;
      nomTemp = "";
      cognomTemp = "";
      demanarSeguentDada();
    } catch (NumberFormatException e) {
      println("L'edat ha de ser un nombre enter vàlid. Torna a escriure l'edat:");
    }
  }
}

void demanarSeguentDada() {
  if (estatEntrada == 0) {
    println("\n--- Nou alumne ---");
    println("Introdueix el NOM i prem INTRO:");
  } else if (estatEntrada == 1) {
    println("Introdueix el COGNOM i prem INTRO:");
  } else if (estatEntrada == 2) {
    println("Introdueix l'EDAT i prem INTRO:");
  }
}

void mostrarAlumnesOrdenats() {
  List<Alumne> ordenats = new ArrayList<Alumne>(llistaAlumnes);
  Collections.sort(ordenats, new Comparator<Alumne>() {
    public int compare(Alumne a1, Alumne a2) {
      return a1.getCognom().compareToIgnoreCase(a2.getCognom());
    }
  });

  println("\n=== LLISTAT D'ALUMNES (ORDENAT PER COGNOM) ===");
  if (ordenats.isEmpty()) {
    println("(No hi ha cap alumne registrat)");
  } else {
    for (Alumne a : ordenats) {
      println(" - " + a.toString());
    }
  }
}

@SuppressWarnings("unchecked")
List<Alumne> carregarAlumnes() {
  File f = new File(rutaFitxer);
  if (!f.exists()) {
    return new ArrayList<Alumne>();
  }

  try {
    ObjectInputStream ois = new ObjectInputStream(new FileInputStream(f));
    List<Alumne> recuperats = (List<Alumne>) ois.readObject();
    ois.close();
    return recuperats;
  } catch (Exception e) {
    println("Avís en llegir alumnes.dat: " + e.getMessage());
    return new ArrayList<Alumne>();
  }
}

void guardarAlumnes(List<Alumne> llista) {
  try {
    ObjectOutputStream oos = new ObjectOutputStream(new FileOutputStream(rutaFitxer));
    oos.writeObject(llista);
    oos.close();
  } catch (IOException e) {
    println("Error en guardar alumnes.dat: " + e.getMessage());
  }
}
