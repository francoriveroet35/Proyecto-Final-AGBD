Juego juego;

void settings() {
  fullScreen();
}

void setup() {
  juego = new Juego();
    try {
    Class.forName("org.mariadb.jdbc.Driver");
    println("CONECTOR DETECTADO");
  } catch (Exception e) {
    println("ERROR: " + e.getMessage());
  }
}

void draw() {
  juego.actualizar();
  juego.dibujar();
}

void mousePressed() {
  juego.mousePressed();
}
