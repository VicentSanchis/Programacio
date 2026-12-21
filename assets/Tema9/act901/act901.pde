import javax.swing.JOptionPane;
import processing.core.*;

Botons menu;
color fons;
boolean esPistatxo = true;
String salutacio = "";
ArrayList<PVector> cercles = new ArrayList<PVector>();
ArrayList<Integer> colorsCercles = new ArrayList<Integer>();

void setup() {
    size(640, 480);
    fons = color(180, 235, 160); // Pistatxo inicial
    menu = new Botons(this);
}

void draw() {
    background(fons);

    for (int i = 0; i < cercles.size(); i++) {
        PVector p = cercles.get(i);
        fill(colorsCercles.get(i));
        noStroke();
        ellipse(p.x, p.y, 20, 20);
    }

    if (!salutacio.isEmpty()) {
        fill(0);
        textSize(22);
        textAlign(CENTER, CENTER);
        text(salutacio, width / 2, height - 60);
    }

    menu.display();
}

void alternarColorFons() {
   println("AlternarColor");
    esPistatxo = !esPistatxo;
    fons = esPistatxo ? color(180, 235, 160) : color(255, 60, 180); // Pistatxo / Fúcsia
}

void demanarNomISaludar() {
    String nom = JOptionPane.showInputDialog(null, "Introdueix el teu nom:", "Salutació", JOptionPane.QUESTION_MESSAGE);
    if (nom != null && !nom.trim().isEmpty()) {
        salutacio = "Hola " + nom.trim();
    }
}

void afegirCercleContrastat() {
    float x = random(30, width - 30);
    float y = random(110, height - 100);
    // Color contrastat respecte al fons actual (clar -> fosc, fosc -> clar)
    float lluminositat = (red(fons) + green(fons) + blue(fons)) / 3.0;
    color cContrari = (lluminositat > 127) ? color(25, 25, 80) : color(255, 240, 120);
    cercles.add(new PVector(x, y));
    colorsCercles.add(cContrari);
}

void tancarAplicacio() {
    exit();
}
