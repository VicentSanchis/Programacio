    Opcions opcions;
    String strDia, strMes, strAny;

    void setup() {
        size(640, 480);
        opcions = new Opcions(this);
        strDia = "1";
        strMes = "GENER";
        strAny = "1900";
    }

    void draw() {
        background(200);
        opcions.display();
        textSize(40);
        textAlign(CENTER);
        text(strDia + " - " + strMes + " - " + strAny, 320, 240);
    }

    void setDia(String d) {
        this.strDia = d;
    }

    void setMes(String m) {
        this.strMes = m;
    }

    void setAny(String y) {
        this.strAny = y;
    }
