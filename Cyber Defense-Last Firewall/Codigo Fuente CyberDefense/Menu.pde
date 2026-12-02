class Menu {

  Juego juego;

  Menu(Juego juego) {
    this.juego = juego;
  }

  void dibujar() {

    background(10, 15, 30);

    fill(0, 200, 255);
    textAlign(CENTER);
    textSize(42);
    text("CYBER DEFENSE", width/2, height/2 - 230);

    fill(255);
    textSize(24);
    text("LAST FIREWALL", width/2, height/2 - 190);

    // MENU PRINCIPAL

    if (juego.estado == 0) {

      fill(190, 200, 215);
      textSize(17);
      text("Protege el núcleo de datos de las amenazas digitales.",
           width/2, height/2 - 120);

      dibujarBoton("JUGAR", height/2 - 20);
      dibujarBoton("MAS INFORMACION", height/2 + 55);
      dibujarBoton("RANKING", height/2 + 130);

      fill(80, 100, 130);
      textSize(13);
      text("TOWER DEFENSE  |  CYBER SECURITY",
           width/2 - 100 , height/2 + 220);
    }

    // INFORMACION

    else if (juego.estado == 2) {

      fill(0, 200, 255);
      textSize(28);
      text("INFORMACION DEL PROYECTO",
           width/2, height/2 - 130);

      fill(220);
      textSize(17);

      text("Cyber Defense - Last Firewall es un videojuego",
           width/2, height/2 - 75);

      text("desarrollado individualmente por Franco Rivero.",
           width/2, height/2 - 45);

      text("Fue creado para las materias de Proyecto Informático II",
           width/2, height/2 - 5);

      text("y Programación Orientada a Objetos.",
           width/2, height/2 + 25);

      text("Escuela Técnica N°35",
           width/2, height/2 + 65);

      text("\"Ingeniero Eduardo Latzina\"",
           width/2, height/2 + 95);

      fill(0, 200, 255);
      textSize(15);
      text("Gracias por jugar.",
           width/2, height/2 + 145);

      dibujarBoton("VOLVER", height/2 + 210);
    }

    // RANKING

    else if (juego.estado == 6) {

      dibujarRanking();
    }

    textAlign(LEFT);
  }

  // PANTALLA DE RANKING

  void dibujarRanking() {

    fill(0, 200, 255);
    textAlign(CENTER);
    textSize(30);

    text("RANKING - VICTORIAS MAS RAPIDAS",
         width/2, height/2 - 130);

    String[][] ranking = juego.bd.obtenerRanking();

    textSize(18);

    fill(255);
    text("POSICION", width/2 - 250, height/2 - 80);
    text("JUGADOR", width/2 - 50, height/2 - 80);
    text("TIEMPO", width/2 + 150, height/2 - 80);

    for (int i = 0; i < 10; i++) {

      float y = height/2 - 45 + i * 32;

      if (ranking[i][0] != null) {

        fill(255);

        text("#" + (i + 1),
             width/2 - 250, y);

        text(ranking[i][0],
             width/2 - 50, y);

        int segundos = int(ranking[i][1]);

        String tiempoTexto = segundos + " seg";

        text(tiempoTexto,
             width/2 + 150, y);

      } else {

        fill(100, 120, 140);

        text("#" + (i + 1),
             width/2 - 250, y);

        text("---",
             width/2 - 50, y);

        text("---",
             width/2 + 150, y);
      }
    }

    dibujarBoton("VOLVER", height/2 + 300);
  }

  // BOTONES

  void dibujarBoton(String nombre, float y) {

    rectMode(CENTER);

    fill(30, 45, 65);
    stroke(0, 180, 255);
    strokeWeight(2);

    rect(width/2, y, 240, 55, 10);

    fill(255);
    textAlign(CENTER, CENTER);
    textSize(18);

    text(nombre, width/2, y);

    rectMode(CORNER);
    textAlign(LEFT);
    noStroke();
  }

  // CLICS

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

      // INFORMACION

      if (mouseX > centroX - 120 &&
          mouseX < centroX + 120 &&
          mouseY > centroY + 28 &&
          mouseY < centroY + 82) {

        juego.estado = 2;
        return;
      }

      // RANKING

      if (mouseX > centroX - 120 &&
          mouseX < centroX + 120 &&
          mouseY > centroY + 103 &&
          mouseY < centroY + 157) {

        juego.estado = 6;
        return;
      }
    }

    // INFORMACION

    else if (juego.estado == 2) {

      if (mouseX > centroX - 120 &&
          mouseX < centroX + 120 &&
          mouseY > centroY + 183 &&
          mouseY < centroY + 237) {

        juego.estado = 0;
        return;
      }
    }

    // RANKING

    else if (juego.estado == 6) {

      if (mouseX > centroX - 120 &&
          mouseX < centroX + 120 &&
          mouseY > centroY + 273 &&
          mouseY < centroY + 327) {

        juego.estado = 0;
        return;
      }
    }
  }
}
