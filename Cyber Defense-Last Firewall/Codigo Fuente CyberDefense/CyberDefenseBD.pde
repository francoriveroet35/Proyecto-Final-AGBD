Juego juego;
ConexionBD bd;

void settings() {
  fullScreen();
}

void setup() {
  bd = new ConexionBD();
  boolean conectado = bd.iniciar();

  if (conectado) {
    println("CONEXION EXITOSA");
    juego = new Juego(bd);
  } else {
    println("NO SE PUDO CONECTAR");
    exit();
  }
  println("Pantalla: " + displayWidth + " x " + displayHeight);
  println("Juego: " + width + " x " + height);
}

void draw() {
  if (juego == null) return;

  juego.actualizar();
  juego.dibujar();

  fill(255);
  textSize(20);
  textAlign(LEFT, TOP);
  text("FPS: " + int(frameRate), 20, 20);
}

void mousePressed() {
  if (juego != null) {
    juego.mousePressed();
  }
}
