void setup() {
  size(400, 200);
  println("Prem tecles dins de la finestra (lletres, números o espai)...");
}

void draw() {
  background(240);
}

void keyPressed() {
  if (key == ' ') {
    println("Has premut la BARRA ESPAIADORA");
  } else if (key >= '0' && key <= '9') {
    println("Has premut un NÚMERO: " + key);
  } else if ((key >= 'a' && key <= 'z') || (key >= 'A' && key <= 'Z')) {
    println("Has premut una LLETRA: " + key);
  } else {
    println("Has premut una altra tecla: " + key + " (codi: " + int(key) + ")");
  }
}
