int ample, altura;
int font;
int vora;
color pinta;
Opcions opcions;

void setup () {
  size(640,480);
  opcions = new Opcions(this);
  pinta   = color(255);
  vora    = 0;
  font    = 12;
  ample   = 100;
  altura  = 100;
}

void draw () {
  clear();
  background(200);
  strokeWeight(vora);
  fill(pinta);
  ellipse(320,240,ample,altura);
  fill(0);
  textAlign(CENTER);
  textSize(font);
  text("hola",320,246);
  opcions.display();
}

void setBorder(boolean value) {
  if (value) 
    vora = 2;
    
  else
    vora = 0;
}

void setFont (boolean value) {
  if (value)
    font = 32;
    
  else
    font = 12;
}

void pintaRoig (boolean value) {
  if (value)
    pinta = color(255,0,0);
  
  else
    pinta = color(255);
}

void setVertical (boolean value) {
  if (value)
    altura = 200;
    
  else
    altura = 100;
}

void setHoritzontal (boolean value) {
  if (value)
    ample = 200;
    
  else
    ample = 100;
}
