class Menu {

  Juego juego;

  Menu(Juego juego) {
    this.juego = juego;
  }

  void dibujar() {

    background(10, 15, 30);

    // Titulo principal

    fill(0, 200, 255);
    textAlign(CENTER);
    textSize(42);
    text("CYBER DEFENSE", width/2, height/2 - 230);

    fill(255);
    textSize(24);
    text("LAST FIREWALL", width/2, height/2 - 190);

    // Menu principal

    if (juego.estado == 0) {

      // Subtitulo
      fill(190, 200, 215);
      textSize(17);
      text("Protege el núcleo de datos de las amenazas digitales.",
           width/2, height/2 - 120);

      dibujarBoton("JUGAR", height/2 - 20);
      dibujarBoton("MAS INFORMACION", height/2 + 55);

      // Decoracion
      fill(80, 100, 130);
      textSize(13);
      text("TOWER DEFENSE  |  CYBER SECURITY",
           width/2 - 100, height/2 + 140);
    }

    // Mas informacion

    else if (juego.estado == 2) {

      fill(0, 200, 255);
      textSize(28);
      text("INFORMACION DEL PROYECTO",
           width/2, height/2 - 130);

      fill(220);
      textSize(17);

      text(
        "Cyber Defense - Last Firewall es un videojuego",
        width/2, height/2 - 75
      );

      text(
        "desarrollado individualmente por Franco Rivero.",
        width/2, height/2 - 45
      );

      text(
        "Fue creado para las materias de Proyecto Informático II",
        width/2, height/2 - 5
      );

      text(
        "y Programación Orientada a Objetos.",
        width/2, height/2 + 25
      );

      text(
        "Escuela Técnica N°35",
        width/2, height/2 + 65
      );

      text(
        "\"Ingeniero Eduardo Latzina\"",
        width/2, height/2 + 95
      );

      fill(0, 200, 255);
      textSize(15);
      text(
        "Gracias por jugar.",
        width/2, height/2 + 145
      );

      dibujarBoton("VOLVER", height/2 + 210);
    }

    textAlign(LEFT);
  }

  // Dibujar botones

  void dibujarBoton(String nombre, float y) {

    rectMode(CENTER);

    // Fondo
    fill(30, 45, 65);
    stroke(0, 180, 255);
    strokeWeight(2);

    rect(width/2, y, 240, 55, 10);

    // Texto
    fill(255);
    textAlign(CENTER, CENTER);
    textSize(18);

    text(nombre, width/2, y);

    rectMode(CORNER);
    textAlign(LEFT);
    noStroke();
  }

  // Detectar clics

  void mousePressed() {

    float centroX = width/2;
    float centroY = height/2;

    // MENU PRINCIPAL

    if (juego.estado == 0) {

      // JUGAR
      if (mouseX > centroX - 120 &&
          mouseX < centroX + 120 &&
          mouseY > centroY - 47 &&
          mouseY < centroY + 7) {

        juego.comenzar();
        return;
      }

      // MAS INFORMACION
      if (mouseX > centroX - 120 &&
          mouseX < centroX + 120 &&
          mouseY > centroY + 28 &&
          mouseY < centroY + 82) {

        juego.estado = 2;
        return;
      }
    }

    // PANTALLA DE INFORMACION

    else if (juego.estado == 2) {

      // VOLVER
      if (mouseX > centroX - 120 &&
          mouseX < centroX + 120 &&
          mouseY > centroY + 183 &&
          mouseY < centroY + 237) {

        juego.estado = 0;
        return;
      }
    }
  }
}
