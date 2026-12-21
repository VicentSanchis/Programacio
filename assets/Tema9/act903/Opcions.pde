import java.util.*; //<>// //<>// //<>//
import controlP5.*;

public class Opcions implements ControlListener {
  private ControlP5 cp5;
  private ScrollableList ddlDia, ddlMes, ddlAny;
  private Button btnSubmit;
  private String dia, mes, any;

  public Opcions(PApplet parent) {
    cp5 = new ControlP5(parent);
    cp5.addListener(this);
    cp5.setFont(createFont("DejaVu Sans", 12, true));

    ddlDia = cp5.addScrollableList("dia");
    ddlDia.setHeight(200);
    ddlDia.setPosition(50, 50);
    ddlDia.setBarHeight(22);
    ddlDia.setItemHeight(22);
    ddlDia.setOpen(false);
    for (int i = 1; i <= 31; i++)
      ddlDia.addItem(String.valueOf(i), i);

    ddlMes = cp5.addScrollableList("mes");
    ddlMes.setHeight(200);
    ddlMes.setPosition(160, 50);
    ddlMes.setBarHeight(20);
    ddlMes.setItemHeight(20);
    ddlMes.setOpen(false);
    ddlMes.addItem("GENER", 1);
    ddlMes.addItem("FEBRER", 2);
    ddlMes.addItem("MARÇ", 3);
    ddlMes.addItem("ABRIL", 4);
    ddlMes.addItem("MAIG", 5);
    ddlMes.addItem("JUNY", 6);
    ddlMes.addItem("JULIOL", 7);
    ddlMes.addItem("AGOST", 8);
    ddlMes.addItem("SETEMBRE", 9);
    ddlMes.addItem("OCTUBRE", 10);
    ddlMes.addItem("NOVEMBRE", 11);
    ddlMes.addItem("DESEMBRE", 12);

    ddlAny = cp5.addScrollableList("any");
    ddlAny.setHeight(200);
    ddlAny.setPosition(270, 50);
    ddlAny.setBarHeight(20);
    ddlAny.setItemHeight(20);
    ddlAny.setOpen(false);

    for (int i = 1950; i < 2020; i++)
      ddlAny.addItem(String.valueOf(i), i);

    btnSubmit = cp5.addButton("Aplicar")
      .setSize(120, 30)
      .setPosition(100, 100);
  }

  public void controlEvent(ControlEvent theEvent) {
    if (!theEvent.isController()) return;

    String name = theEvent.getController().getName();

    switch (name) {
      case "dia": case "mes": case "any":
        int index = (int) theEvent.getController().getValue();
        ScrollableList llista = cp5.get(ScrollableList.class, name);
        if (index >= 0 && index < llista.getItems().size()) {
          String valor = llista.getItem(index).get("name").toString();
          if (name.equals("dia")) {
            dia = valor;
          } else if (name.equals("mes")) {
            mes = valor;
            
          } else {
            any = valor;
          }
        }
        break;
      
    case "Aplicar":
      setDia(dia);
      setMes(mes);
      setAny(any);
      break;
    }
  }

  public void display() {
    ddlDia.show();
    ddlMes.show();
    ddlAny.show();
    btnSubmit.show();
  }
}
