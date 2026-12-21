import java.util.*;
import controlP5.*;

public class Opcions implements ControlListener {
  private ControlP5 cp5;
  private CheckBox checkbox;
  private Button btnSubmit;
  private PVector position;
  
  public Opcions(PApplet parent){
    cp5 = new ControlP5(parent);
    cp5.addListener(this);
         
    position = new PVector(25,50);
    checkbox = cp5.addCheckBox("checkBox")
      .setPosition(position.x, position.y)
      .setSize(25, 25)
      .setItemsPerRow(1)
      .setSpacingRow(15)
      .addItem("ROIG", 50)
      .addItem("FONT GRAN", 100)
      .addItem("VORA", 150)
      .addItem("VERTICAL", 200)
      .addItem("HORITZONTAL", 255)
      .setBackgroundHeight(150)
      .setColorLabels(color(0,0,0));
      
    btnSubmit = cp5.addButton("Aplicar")
      .setPosition(15,250)
      .setSize(120,20);
  }
  
  public void controlEvent(ControlEvent theEvent) {
    switch (theEvent.getName()) {
      case "Aplicar":
        List<Toggle> optionsList = checkbox.getItems();
        for (Toggle item : optionsList) {
          println(item.getName() + " - " + item.getState());
          switch (item.getName()) {
            case "ROIG":
              pintaRoig(item.getState());
            break;
          
            case "FONT GRAN":
              setFont(item.getState());
            break;
          
            case "VORA":
              setBorder(item.getState());
            break;
          
            case "VERTICAL":
              setVertical(item.getState());
            break;
          
            case "HORITZONTAL":
              setHoritzontal(item.getState());
            break;
          }
        } //<>//
        break;
      }
    }
 
  public void display() {
    fill(0);
    textSize(16);
    textAlign(CENTER);
    text ("OPCIONS",position.x+45, position.y-20);
    fill(255);
    strokeWeight(1);
    rect(position.x-10, position.y-10, 120, 205);
    checkbox.show();
  }
}
