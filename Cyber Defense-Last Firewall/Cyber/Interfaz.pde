class Interfaz {

  Juego juego;

  Interfaz(Juego juego) {
    this.juego = juego;
  }

  void dibujar() {

    fill(255);
    textSize(18);
    textAlign(LEFT);

    // Informacion de arriba a la izquierda

    text("Dinero: $" + juego.dinero, 20, 30);
    text("Vidas: " + juego.vidas, 20, 60);
    text("Oleada: " + juego.oleada.numero, 20, 90);

    // Botones de torres adaptados a la pantalla

    float yBotones = height - 100;

    dibujarBotonTorre(90, yBotones, 1);
    dibujarBotonTorre(180, yBotones, 2);

    // Boton de pausa

    dibujarBotonUI("PAUSAR", width - 100, 40, false);

    // Informacion de la torre seleccionada

if (juego.torreElegida != null) {

  float centroX = width / 2.0;
  float baseY = height - 130;

  fill(255, 230, 0);
  textAlign(LEFT);
  textSize(18);

  text(
    "Torre seleccionada: Nivel " +
    juego.torreElegida.nivel,
    centroX - 150, baseY
  );

  if (juego.torreElegida.nivel < 3) {

    text(
      "Costo de mejora: $" +
      (juego.torreElegida.nivel * 100),
      centroX - 150, baseY + 30
    );

    dibujarBotonUI(
      "MEJORAR",
      centroX,
      baseY + 75,
      false
    );

  } else {

    text(
      "Nivel maximo alcanzado",
      centroX - 150, baseY + 30
    );
  }
}

    textAlign(LEFT);
  }

  // Botones cuadrados de torres

  void dibujarBotonTorre(float x, float y, int tipo) {

    rectMode(CENTER);

    boolean seleccionado =
      juego.torreSeleccionada == tipo;

    // Fondo del boton

    if (seleccionado) {
      fill(0, 100, 180);
      stroke(0, 220, 255);
      strokeWeight(3);
    } else {
      fill(30, 40, 55);
      stroke(100, 120, 150);
      strokeWeight(1);
    }

    rect(x, y, 65, 65, 8);

    // Previsualizacion Antivirus

    if (tipo == 1) {

      noStroke();
      fill(40, 100, 150);
      rect(x, y + 12, 32, 12, 4);

      fill(0, 200, 255);
      rect(x, y - 3, 24, 30, 5);

      fill(180, 240, 255);
      rect(x, y - 20, 16, 8, 3);

      fill(255);
      ellipse(x, y - 3, 8, 8);
    }

    // Previsualizacion Firewall

    if (tipo == 2) {

      noStroke();
      fill(150, 80, 30);
      rect(x, y + 12, 34, 12, 4);

      fill(255, 130, 40);
      rect(x, y - 3, 30, 30, 5);

      fill(255, 220, 100);
      rect(x, y - 3, 18, 18, 3);

      fill(255);
      ellipse(x, y - 3, 8, 8);
    }

    // Nombre y costo

    fill(255);
    textAlign(CENTER);
    textSize(12);

    if (tipo == 1) {
      text("ANTIVIRUS", x, y + 48);
      text("$100", x, y + 62);
    } else {
      text("FIREWALL", x, y + 48);
      text("$200", x, y + 62);
    }

    rectMode(CORNER);
    textAlign(LEFT);
    noStroke();
  }

  // Botones generales

  void dibujarBotonUI(String nombre, float x, float y,
                       boolean seleccionado) {

    rectMode(CENTER);

    if (seleccionado) {
      fill(0, 180, 255);
    } else {
      fill(35, 50, 70);
    }

    stroke(120, 180, 255);
    strokeWeight(1);

    rect(x, y, 180, 40, 8);

    fill(255);
    textAlign(CENTER, CENTER);
    textSize(14);

    text(nombre, x, y);

    rectMode(CORNER);
    textAlign(LEFT);
    noStroke();
  }

  // PAUSA

  void dibujarPausa() {

    fill(0, 0, 0, 190);
    noStroke();
    rect(0, 0, width, height);

    fill(255);
    textAlign(CENTER);

    textSize(38);
    text("JUEGO PAUSADO", width/2, height/2 - 120);

    dibujarBoton("CONTINUAR", height/2 + 25);
    dibujarBoton("MENU PRINCIPAL", height/2 + 95);

    textAlign(LEFT);
  }

  // VICTORIA

  void dibujarVictoria() {

    background(10, 30, 25);

    fill(0, 255, 150);
    textAlign(CENTER);
    textSize(42);

    text("¡VICTORIA!", width/2, height/2 - 100);

    fill(255);
    textSize(20);

    text(
      "Protegiste el nucleo de datos.",
      width/2, height/2 - 50
    );

    dibujarBoton("JUGAR NUEVAMENTE", height/2 + 40);

    textAlign(LEFT);
  }

  // DERROTA

  void dibujarDerrota() {

    background(35, 10, 15);

    fill(255, 60, 60);
    textAlign(CENTER);
    textSize(42);

    text("DERROTA", width/2, height/2 - 100);

    fill(255);
    textSize(20);

    text(
      "El núcleo de datos fue comprometido.",
      width/2, height/2 - 50
    );

    dibujarBoton("VOLVER A INTENTAR", height/2 + 40);

    textAlign(LEFT);
  }

  // Boton centrado

  void dibujarBoton(String nombre, float y) {

    rectMode(CENTER);

    fill(0, 120, 200);
    rect(width/2, y, 230, 50, 10);

    fill(255);
    textAlign(CENTER, CENTER);
    textSize(17);

    text(nombre, width/2, y);

    rectMode(CORNER);
    textAlign(LEFT);
  }
}
