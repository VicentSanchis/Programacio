import java.util.*; //<>//
import controlP5.*;

public class Opcions implements ControlListener {
  private ControlP5 cp5;
  private RadioButton r1;
  private PVector position;
  private PFont font;

  public Opcions(PApplet parent) {
    cp5 = new ControlP5(parent);
    cp5.addListener(this);
    cp5.setFont(createFont("DejaVu Sans", 11, true));
    font = createFont("DejaVu Sans", 32);

    position = new PVector(50, 50);
    r1 = cp5.addRadioButton("radioButton");
    r1.setPosition(position.x, position.y);
    r1.setSize(20, 20);
    r1.setColorForeground(color(120, 120, 250));
    r1.setColorActive(color(255, 120, 120));
    r1.setColorLabel(color(0));
    r1.setItemsPerRow(1);
    r1.setSpacingRow(12);
    r1.addItem("Humble Crush", 1);
    r1.addItem("Merguda Serif", 2);
    r1.addItem("Old London", 3);
    r1.addItem("Romance Delighter", 4);
    r1.addItem("DejaVu", 5);
  }

  public void controlEvent(ControlEvent theEvent) {
    int value = (int) theEvent.getValue();
    
    try {
    switch (value) {
      case 1: font = createFont ("./fonts/HumbleCrush.otf", 32);      break; 
      case 2: font = createFont ("./fonts/MergudaSerif.otf", 32);     break;
      case 3: font = createFont ("./fonts/OldLondon.ttf", 32);        break;
      case 4: font = createFont ("./fonts/RomanceDelighter.ttf", 32); break;
      case 5: font = createFont ("DejaVu Sans", 32); break;
    }
    } catch (Exception e) {
      e.printStackTrace();
    }
  }
  
  public PFont getFont () {
    return this.font;
  }

  public void display() {
    fill(0);
    textSize(16);
    textAlign(LEFT);
    text("CANVIA LA FONT", position.x + 10, position.y - 20);
    fill(255);
    strokeWeight(1);
    rect(position.x - 10, position.y - 10, 165, 180);
    stroke(0);
    
    r1.show();
  }
}
